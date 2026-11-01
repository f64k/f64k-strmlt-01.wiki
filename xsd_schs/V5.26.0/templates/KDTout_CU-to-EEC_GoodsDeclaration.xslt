<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
	xmlns:ns1="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:ns2="urn:customs.ru:Information:CustomsDocuments:KDTout_CU:5.24.0" 
	xmlns:ns3="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
	xmlns:ns4="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
	exclude-result-prefixes="xs ns0 ns1 ns2 ns3 ns4">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_KDToutCU" select="ns2:KDTout_CU"/>
		<gdgdc:GoodsDeclaration 
			xmlns:gdgdc="urn:EEC:R:055:GoodsDeclaration:v1.0.0"
			xmlns:cacdo="urn:EEC:M:CA:ComplexDataObjects:v1.8.1" 
			xmlns:casdo="urn:EEC:M:CA:SimpleDataObjects:v1.8.1" 
			xmlns:ccdo="urn:EEC:M:ComplexDataObjects:v0.4.14" 
			xmlns:csdo="urn:EEC:M:SimpleDataObjects:v0.4.14">
			<xsl:for-each select="$var1_KDToutCU">
				<csdo:EDocCode>
					<xsl:value-of select="string(ns2:EECEDocHeaderAddInfo/ns4:EDocCode)"/>
				</csdo:EDocCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU">
				<csdo:EDocId>
					<xsl:value-of select="string(ns1:DocumentID)"/>
				</csdo:EDocId>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns1:RefDocumentID">
				<csdo:EDocRefId>
					<xsl:value-of select="string(.)"/>
				</csdo:EDocRefId>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU">
				<csdo:EDocDateTime>
					<xsl:value-of select="string(ns2:EECEDocHeaderAddInfo/ns4:EDocDateTime)"/>
				</csdo:EDocDateTime>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU">
				<csdo:ObjectOrdinal>
					<xsl:value-of select="string(number(string(ns2:KDTNumber)))"/>
				</csdo:ObjectOrdinal>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU">
				<xsl:variable name="var2_GtdRegistryNumber" select="ns2:GtdRegistryNumber"/>
				<cacdo:CustomsDeclarationIdDetails>
					<csdo:CustomsOfficeCode>
						<xsl:value-of select="string($var2_GtdRegistryNumber/ns1:CustomsCode)"/>
					</csdo:CustomsOfficeCode>
					<csdo:DocCreationDate>
						<xsl:value-of select="string($var2_GtdRegistryNumber/ns1:RegistrationDate)"/>
					</csdo:DocCreationDate>
					<casdo:CustomsDocumentId>
						<xsl:value-of select="string($var2_GtdRegistryNumber/ns1:GTDNumber)"/>
					</casdo:CustomsDocumentId>
				</cacdo:CustomsDeclarationIdDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU">
				<casdo:DeclarationKindCode>
					<xsl:value-of select="string(ns2:CustomsProcedure)"/>
				</casdo:DeclarationKindCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:CustomsModeCode">
				<casdo:CustomsProcedureCode>
					<xsl:attribute name="codeListId">2002</xsl:attribute>
					<xsl:value-of select="string(.)"/>
				</casdo:CustomsProcedureCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:DeclarationKind">
				<casdo:DeclarationFeatureCode>
					<xsl:attribute name="codeListId">2007</xsl:attribute>
					<xsl:value-of select="string(.)"/>
				</casdo:DeclarationFeatureCode>
			</xsl:for-each>
			<casdo:EDocIndicatorCode>ЭД</casdo:EDocIndicatorCode>
			<xsl:for-each select="$var1_KDToutCU/ns2:DocUsageCode">
				<casdo:DocUsageCode>
					<xsl:value-of select="string(.)"/>
				</casdo:DocUsageCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns0:TotalSheetNumber">
				<csdo:PageQuantity>
					<xsl:value-of select="string(number(string(.)))"/>
				</csdo:PageQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns0:SpecificationNumber">
				<casdo:LoadingListsQuantity>
					<xsl:value-of select="string(floor(number(string(.))))"/>
				</casdo:LoadingListsQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns0:SpecificationListNumber">
				<casdo:LoadingListsPageQuantity>
					<xsl:value-of select="string(floor(number(string(.))))"/>
				</casdo:LoadingListsPageQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns0:TotalGoodsNumber">
				<casdo:GoodsQuantity>
					<xsl:value-of select="string(number(string(.)))"/>
				</casdo:GoodsQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns2:KTDoutTotalGoodsNumber">
				<casdo:GDCGoodsQuantity>
					<xsl:value-of select="string(number(string(.)))"/>
				</casdo:GDCGoodsQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns0:TotalPackageNumber">
				<casdo:CargoQuantity>
					<xsl:value-of select="string(floor(number(string(.))))"/>
				</casdo:CargoQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns2:KTDoutDeclarant">
				<xsl:variable name="var2_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
				<xsl:variable name="var3_CommunicationDetails" select="ns4:CommunicationDetails"/>
				<xsl:variable name="var4_result">
					<xsl:for-each select="$var2_RFOrganizationFeatures">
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
					<xsl:for-each select="$var2_RFOrganizationFeatures">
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
					<xsl:for-each select="$var2_RFOrganizationFeatures">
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
									<xsl:for-each select="$var2_RFOrganizationFeatures">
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
									<xsl:for-each select="$var2_RFOrganizationFeatures/ns1:OGRN">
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
						<casdo:CAUniqueCustomsNumberId>
							<xsl:for-each select="ns4:CountryCode">
								<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
							</xsl:for-each>
							<xsl:value-of select="string(ns4:UITNCode)"/>
						</casdo:CAUniqueCustomsNumberId>
					</xsl:for-each>
					<xsl:variable name="var42_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var5_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var21_result">
									<xsl:for-each select="$var2_RFOrganizationFeatures">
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
									<xsl:for-each select="$var2_RFOrganizationFeatures/ns1:INN">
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
									<xsl:for-each select="$var2_RFOrganizationFeatures">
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
								<xsl:for-each select="$var2_RFOrganizationFeatures/ns1:KPP">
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
								<csdo:IdentityDocKindCode>
									<xsl:value-of select="string(.)"/>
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
								<csdo:PostCode>
									<xsl:value-of select="string(.)"/>
								</csdo:PostCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:PostOfficeBoxId">
								<csdo:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</csdo:PostOfficeBoxId>
							</xsl:for-each>
						</ccdo:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="$var3_CommunicationDetails/ns1:Phone">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var3_CommunicationDetails/ns1:Fax">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var3_CommunicationDetails/ns1:Telex">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var3_CommunicationDetails/ns1:E_mail">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="ns4:SubjectBranch">
						<xsl:variable name="var49_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var50_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var51_result">
							<xsl:for-each select="$var49_RFOrganizationFeatures">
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
						<xsl:variable name="var52_resultof_any" select="boolean(string($var51_result))"/>
						<xsl:variable name="var53_result">
							<xsl:for-each select="$var49_RFOrganizationFeatures">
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
						<xsl:variable name="var54_resultof_any" select="boolean(string($var53_result))"/>
						<xsl:variable name="var55_result">
							<xsl:for-each select="$var49_RFOrganizationFeatures">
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
						<xsl:variable name="var56_resultof_any" select="boolean(string($var55_result))"/>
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
								<xsl:variable name="var57_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var57_CodeListId)) != 'false'"><xsl:for-each select="$var57_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var67_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var54_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var58_result">
											<xsl:for-each select="$var49_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var58_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var59_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var60_result">
											<xsl:for-each select="$var59_KGOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var60_result))) != 'false'">
												<xsl:variable name="var61_result">
													<xsl:for-each select="$var59_KGOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var61_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var67_result) != 'false')) != 'false'">
								<xsl:variable name="var64_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var54_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var49_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var62_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var63_result">
												<xsl:for-each select="$var62_KGOrganizationFeatures">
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
											<xsl:if test="string(boolean(string($var63_result))) != 'false'">
												<xsl:for-each select="$var62_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var65_" select="string(string-length(string($var64_val)))"/>
								<xsl:variable name="var66_resultof_equal" select="($var65_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var66_resultof_equal) != 'false') or (($var65_ = '15') or ($var65_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var66_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var65_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var65_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var64_val)"/>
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
							<xsl:variable name="var89_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var56_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var68_result">
											<xsl:for-each select="$var49_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var68_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var69_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var70_result">
											<xsl:for-each select="$var69_RKOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var70_result))) != 'false'">
												<xsl:variable name="var71_result">
													<xsl:for-each select="$var69_RKOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var71_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var72_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var73_result">
													<xsl:for-each select="$var72_RBOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var73_result))) != 'false'">
														<xsl:variable name="var74_result">
															<xsl:for-each select="$var72_RBOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var74_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var75_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var76_result">
															<xsl:for-each select="$var75_RAOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var76_result))) != 'false'">
																<xsl:variable name="var77_result">
																	<xsl:for-each select="$var75_RAOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var77_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var78_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var79_result">
																	<xsl:for-each select="$var78_KGOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var79_result))) != 'false'">
																		<xsl:variable name="var80_result">
																			<xsl:for-each select="$var78_KGOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var80_result))"/>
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
							<xsl:if test="string((string($var89_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var56_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var49_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var81_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var82_result">
												<xsl:for-each select="$var81_RKOrganizationFeatures">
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
												<xsl:when test="string(boolean(string($var82_result))) != 'false'">
													<xsl:for-each select="$var81_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var83_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var84_result">
														<xsl:for-each select="$var83_RBOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var84_result))) != 'false'">
															<xsl:for-each select="$var83_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var85_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var86_result">
																<xsl:for-each select="$var85_RAOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var86_result))) != 'false'">
																	<xsl:for-each select="$var85_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var87_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var88_result">
																		<xsl:for-each select="$var87_KGOrganizationFeatures">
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
																	<xsl:if test="string(boolean(string($var88_result))) != 'false'">
																		<xsl:for-each select="$var87_KGOrganizationFeatures/ns1:KGINN">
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
							<xsl:variable name="var91_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var52_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var90_result">
											<xsl:for-each select="$var49_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var90_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var91_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var52_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var49_RFOrganizationFeatures/ns1:KPP">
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
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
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
			<xsl:for-each select="$var1_KDToutCU">
				<xsl:variable name="var92_KDToutCUGoodsShipment" select="ns2:KDToutGoodsShipment"/>
				<xsl:variable name="var93_KDToutCUPayments" select="$var92_KDToutCUGoodsShipment/ns2:KDToutPayments"/>
				<xsl:variable name="var94_RBOriginCountryCode" select="$var92_KDToutCUGoodsShipment/ns0:RBOriginCountryCode"/>
				<xsl:variable name="var95_OriginCountryName" select="$var92_KDToutCUGoodsShipment/ns0:OriginCountryName"/>
				<xsl:variable name="var96_OriginCountryCode" select="$var92_KDToutCUGoodsShipment/ns0:OriginCountryCode"/>
				<xsl:variable name="var97_KDToutCUMainContractTerms" select="$var92_KDToutCUGoodsShipment/ns2:KDToutMainContractTerms"/>
				<xsl:variable name="var98_KDToutCUConsigment" select="$var92_KDToutCUGoodsShipment/ns2:KTDoutConsigment"/>
				<xsl:variable name="var99_resultof_exists" select="boolean($var95_OriginCountryName)"/>
				<xsl:variable name="var100_resultof_exists" select="boolean($var94_RBOriginCountryCode)"/>
				<xsl:variable name="var101_resultof_exists" select="boolean($var96_OriginCountryCode)"/>
				<cacdo:GDGoodsShipmentDetails>
					<xsl:variable name="var110.1_result">
						<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:variable name="var104.1_result">
						<xsl:for-each select="$var98_KDToutCUConsigment">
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
					<xsl:variable name="var105.1_result">
						<xsl:for-each select="$var98_KDToutCUConsigment">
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
					<xsl:variable name="var111.1_result">
						<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:if test="string((boolean(string($var104.1_result)) or boolean(string($var105.1_result)))) != 'false'">
						<cacdo:DepartureCountryDetails>
							<casdo:CACountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:variable name="var106.1_result">
									<xsl:for-each select="$var98_KDToutCUConsigment">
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
									<xsl:when test="string(boolean(string($var106.1_result))) != 'false'">
										<xsl:for-each select="$var98_KDToutCUConsigment/ns0:DispatchCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'00'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:CACountryCode>
							<xsl:for-each select="$var98_KDToutCUConsigment/ns0:DispatchCountryName">
								<casdo:ShortCountryName>
									<xsl:value-of select="string(.)"/>
								</casdo:ShortCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var98_KDToutCUConsigment/ns0:RBDispatchCountryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
						</cacdo:DepartureCountryDetails>
					</xsl:if>
					<xsl:variable name="var107.1_result">
						<xsl:for-each select="$var98_KDToutCUConsigment">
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
					<xsl:variable name="var108.1_result">
						<xsl:for-each select="$var98_KDToutCUConsigment">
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
					<xsl:if test="string((boolean(string($var107.1_result)) or boolean(string($var108.1_result)))) != 'false'">
						<cacdo:DestinationCountryDetails>
							<casdo:CACountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:variable name="var109.1_result">
									<xsl:for-each select="$var98_KDToutCUConsigment">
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
									<xsl:when test="string(boolean(string($var109.1_result))) != 'false'">
										<xsl:for-each select="$var98_KDToutCUConsigment/ns0:DestinationCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'00'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:CACountryCode>
							<xsl:for-each select="$var98_KDToutCUConsigment/ns0:DestinationCountryName">
								<casdo:ShortCountryName>
									<xsl:value-of select="string(.)"/>
								</casdo:ShortCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var98_KDToutCUConsigment/ns0:RBDestinationCountryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
						</cacdo:DestinationCountryDetails>
					</xsl:if>
					<xsl:if test="string((boolean(string($var110.1_result)) or boolean(string($var111.1_result)))) != 'false'">
						<cacdo:TradeCountryDetails>
							<xsl:for-each select="$var97_KDToutCUMainContractTerms/ns0:TradeCountryCode">
								<casdo:CACountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</casdo:CACountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var97_KDToutCUMainContractTerms/ns0:RBCountryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
						</cacdo:TradeCountryDetails>
					</xsl:if>
					<xsl:for-each select="$var97_KDToutCUMainContractTerms/ns0:CUESADDeliveryTerms">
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
					<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:variable name="var116.1_result">
						<xsl:for-each select="$var97_KDToutCUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:TotalInvoiceAmount)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var117.1_result">
						<xsl:for-each select="$var97_KDToutCUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:ContractCurrencyRate)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:KTDoutConsignor">
						<xsl:variable name="var107_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var108_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var109_result">
							<xsl:for-each select="$var108_RFOrganizationFeatures">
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
						<xsl:variable name="var110_resultof_any" select="boolean(string($var109_result))"/>
						<xsl:variable name="var111_result">
							<xsl:for-each select="$var108_RFOrganizationFeatures">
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
						<xsl:variable name="var112_resultof_any" select="boolean(string($var111_result))"/>
						<xsl:variable name="var113_result">
							<xsl:for-each select="$var108_RFOrganizationFeatures">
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
						<xsl:variable name="var114_resultof_any" select="boolean(string($var113_result))"/>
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
								<xsl:variable name="var115_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var115_CodeListId)) != 'false'"><xsl:for-each select="$var115_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var125_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var114_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var116_result">
											<xsl:for-each select="$var108_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var116_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var117_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var118_result">
											<xsl:for-each select="$var117_KGOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var118_result))) != 'false'">
												<xsl:variable name="var119_result">
													<xsl:for-each select="$var117_KGOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var119_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var125_result) != 'false')) != 'false'">
								<xsl:variable name="var122_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var114_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var108_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var120_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var121_result">
												<xsl:for-each select="$var120_KGOrganizationFeatures">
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
											<xsl:if test="string(boolean(string($var121_result))) != 'false'">
												<xsl:for-each select="$var120_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var123_" select="string(string-length(string($var122_val)))"/>
								<xsl:variable name="var124_resultof_equal" select="($var123_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var124_resultof_equal) != 'false') or (($var123_ = '15') or ($var123_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var124_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var123_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var123_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var122_val)"/>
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
							<xsl:variable name="var147_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var110_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var126_result">
											<xsl:for-each select="$var108_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var126_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var127_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var128_result">
											<xsl:for-each select="$var127_RKOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var128_result))) != 'false'">
												<xsl:variable name="var129_result">
													<xsl:for-each select="$var127_RKOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var129_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var130_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var131_result">
													<xsl:for-each select="$var130_RBOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var131_result))) != 'false'">
														<xsl:variable name="var132_result">
															<xsl:for-each select="$var130_RBOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var132_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var133_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var134_result">
															<xsl:for-each select="$var133_RAOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var134_result))) != 'false'">
																<xsl:variable name="var135_result">
																	<xsl:for-each select="$var133_RAOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var135_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var136_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var137_result">
																	<xsl:for-each select="$var136_KGOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var137_result))) != 'false'">
																		<xsl:variable name="var138_result">
																			<xsl:for-each select="$var136_KGOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var138_result))"/>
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
							<xsl:if test="string((string($var147_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var110_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var108_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var139_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var140_result">
												<xsl:for-each select="$var139_RKOrganizationFeatures">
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
												<xsl:when test="string(boolean(string($var140_result))) != 'false'">
													<xsl:for-each select="$var139_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var141_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var142_result">
														<xsl:for-each select="$var141_RBOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var142_result))) != 'false'">
															<xsl:for-each select="$var141_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var143_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var144_result">
																<xsl:for-each select="$var143_RAOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var144_result))) != 'false'">
																	<xsl:for-each select="$var143_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var145_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var146_result">
																		<xsl:for-each select="$var145_KGOrganizationFeatures">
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
																	<xsl:if test="string(boolean(string($var146_result))) != 'false'">
																		<xsl:for-each select="$var145_KGOrganizationFeatures/ns1:KGINN">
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
							<xsl:variable name="var149_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var112_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var148_result">
											<xsl:for-each select="$var108_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var148_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var149_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var112_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var108_RFOrganizationFeatures/ns1:KPP">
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
								<xsl:variable name="var150_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var151_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var152_IdentityCardNumber" select="ns4:IdentityCardNumber"/>
								<xsl:variable name="var153_resultof_exists" select="boolean($var151_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var150_CountryCode)) != 'false'">
												<xsl:for-each select="$var150_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<csdo:IdentityDocKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var153_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var153_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var151_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var154_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var154_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var154_FullIdentityCardName">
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
											<xsl:when test="string(boolean($var152_IdentityCardNumber)) != 'false'">
												<xsl:for-each select="$var152_IdentityCardNumber">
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
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var107_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var107_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var107_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var107_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectBranch">
								<xsl:variable name="var155_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var156_CommunicationDetails" select="ns4:CommunicationDetails"/>
								<xsl:variable name="var157_result">
									<xsl:for-each select="$var155_RFOrganizationFeatures">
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
								<xsl:variable name="var158_resultof_any" select="boolean(string($var157_result))"/>
								<xsl:variable name="var159_result">
									<xsl:for-each select="$var155_RFOrganizationFeatures">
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
								<xsl:variable name="var160_resultof_any" select="boolean(string($var159_result))"/>
								<xsl:variable name="var161_result">
									<xsl:for-each select="$var155_RFOrganizationFeatures">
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
								<xsl:variable name="var162_resultof_any" select="boolean(string($var161_result))"/>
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
										<xsl:variable name="var163_CodeListId" select="ns4:CodeListId"/>
										<csdo:BusinessEntityTypeCode>
											<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var163_CodeListId)) != 'false'"><xsl:for-each select="$var163_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:value-of select="string(ns4:UnifiedCode)"/>
										</csdo:BusinessEntityTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeName">
										<csdo:BusinessEntityTypeName>
											<xsl:value-of select="string(.)"/>
										</csdo:BusinessEntityTypeName>
									</xsl:for-each>
									<xsl:variable name="var173_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var158_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var164_result">
													<xsl:for-each select="$var155_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var164_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var165_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
												<xsl:variable name="var166_result">
													<xsl:for-each select="$var165_KGOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var166_result))) != 'false'">
														<xsl:variable name="var167_result">
															<xsl:for-each select="$var165_KGOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var167_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var173_result) != 'false')) != 'false'">
										<xsl:variable name="var170_val">
											<xsl:choose>
												<xsl:when test="string((string((string($var158_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var155_RFOrganizationFeatures/ns1:OGRN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var168_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var169_result">
														<xsl:for-each select="$var168_KGOrganizationFeatures">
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
													<xsl:if test="string(boolean(string($var169_result))) != 'false'">
														<xsl:for-each select="$var168_KGOrganizationFeatures/ns1:KGOKPO">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var171_" select="string(string-length(string($var170_val)))"/>
										<xsl:variable name="var172_resultof_equal" select="($var171_ = '13')"/>
										<csdo:BusinessEntityId>
											<xsl:if test="string(((string($var172_resultof_equal) != 'false') or (($var171_ = '15') or ($var171_ = '8')))) != 'false'">
												<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var172_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var171_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var171_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string($var170_val)"/>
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
									<xsl:variable name="var195_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var160_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var174_result">
													<xsl:for-each select="$var155_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var174_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var175_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
												<xsl:variable name="var176_result">
													<xsl:for-each select="$var175_RKOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var176_result))) != 'false'">
														<xsl:variable name="var177_result">
															<xsl:for-each select="$var175_RKOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var177_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var178_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
														<xsl:variable name="var179_result">
															<xsl:for-each select="$var178_RBOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var179_result))) != 'false'">
																<xsl:variable name="var180_result">
																	<xsl:for-each select="$var178_RBOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var180_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var181_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																<xsl:variable name="var182_result">
																	<xsl:for-each select="$var181_RAOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var182_result))) != 'false'">
																		<xsl:variable name="var183_result">
																			<xsl:for-each select="$var181_RAOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var183_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var184_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																		<xsl:variable name="var185_result">
																			<xsl:for-each select="$var184_KGOrganizationFeatures">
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
																			<xsl:when test="string(boolean(string($var185_result))) != 'false'">
																				<xsl:variable name="var186_result">
																					<xsl:for-each select="$var184_KGOrganizationFeatures">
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
																				<xsl:value-of select="boolean(string($var186_result))"/>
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
									<xsl:if test="string((string($var195_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var160_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var155_RFOrganizationFeatures/ns1:INN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var187_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var188_result">
														<xsl:for-each select="$var187_RKOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var188_result))) != 'false'">
															<xsl:for-each select="$var187_RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var189_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var190_result">
																<xsl:for-each select="$var189_RBOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var190_result))) != 'false'">
																	<xsl:for-each select="$var189_RBOrganizationFeatures/ns1:UNP">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var191_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var192_result">
																		<xsl:for-each select="$var191_RAOrganizationFeatures">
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
																		<xsl:when test="string(boolean(string($var192_result))) != 'false'">
																			<xsl:for-each select="$var191_RAOrganizationFeatures/ns1:UNN">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var193_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var194_result">
																				<xsl:for-each select="$var193_KGOrganizationFeatures">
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
																			<xsl:if test="string(boolean(string($var194_result))) != 'false'">
																				<xsl:for-each select="$var193_KGOrganizationFeatures/ns1:KGINN">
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
									<xsl:variable name="var197_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var162_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var196_result">
													<xsl:for-each select="$var155_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var196_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var197_result) != 'false')) != 'false'">
										<csdo:TaxRegistrationReasonCode>
											<xsl:if test="string((string((string($var162_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:for-each select="$var155_RFOrganizationFeatures/ns1:KPP">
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
												<csdo:PostCode>
													<xsl:value-of select="string(.)"/>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
									<xsl:for-each select="$var156_CommunicationDetails/ns1:Phone">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var156_CommunicationDetails/ns1:Fax">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var156_CommunicationDetails/ns1:Telex">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var156_CommunicationDetails/ns1:E_mail">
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
								<xsl:variable name="var198_resultof_cast" select="string(.)"/>
								<casdo:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var198_resultof_cast) = 'true') or (normalize-space($var198_resultof_cast) = '1')))"/>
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
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:KTDoutConsignee">
						<xsl:variable name="var199_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var200_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var201_result">
							<xsl:for-each select="$var200_RFOrganizationFeatures">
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
						<xsl:variable name="var202_resultof_any" select="boolean(string($var201_result))"/>
						<xsl:variable name="var203_result">
							<xsl:for-each select="$var200_RFOrganizationFeatures">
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
						<xsl:variable name="var204_resultof_any" select="boolean(string($var203_result))"/>
						<xsl:variable name="var205_result">
							<xsl:for-each select="$var200_RFOrganizationFeatures">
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
						<xsl:variable name="var206_resultof_any" select="boolean(string($var205_result))"/>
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
								<xsl:variable name="var207_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var207_CodeListId)) != 'false'"><xsl:for-each select="$var207_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var217_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var204_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var208_result">
											<xsl:for-each select="$var200_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var208_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var209_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var210_result">
											<xsl:for-each select="$var209_KGOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var210_result))) != 'false'">
												<xsl:variable name="var211_result">
													<xsl:for-each select="$var209_KGOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var211_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var217_result) != 'false')) != 'false'">
								<xsl:variable name="var214_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var204_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var200_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var212_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var213_result">
												<xsl:for-each select="$var212_KGOrganizationFeatures">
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
											<xsl:if test="string(boolean(string($var213_result))) != 'false'">
												<xsl:for-each select="$var212_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var215_" select="string(string-length(string($var214_val)))"/>
								<xsl:variable name="var216_resultof_equal" select="($var215_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var216_resultof_equal) != 'false') or (($var215_ = '15') or ($var215_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var216_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var215_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var215_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var214_val)"/>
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
							<xsl:variable name="var239_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var206_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var218_result">
											<xsl:for-each select="$var200_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var218_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var219_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var220_result">
											<xsl:for-each select="$var219_RKOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var220_result))) != 'false'">
												<xsl:variable name="var221_result">
													<xsl:for-each select="$var219_RKOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var221_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var222_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var223_result">
													<xsl:for-each select="$var222_RBOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var223_result))) != 'false'">
														<xsl:variable name="var224_result">
															<xsl:for-each select="$var222_RBOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var224_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var225_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var226_result">
															<xsl:for-each select="$var225_RAOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var226_result))) != 'false'">
																<xsl:variable name="var227_result">
																	<xsl:for-each select="$var225_RAOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var227_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var228_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var229_result">
																	<xsl:for-each select="$var228_KGOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var229_result))) != 'false'">
																		<xsl:variable name="var230_result">
																			<xsl:for-each select="$var228_KGOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var230_result))"/>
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
							<xsl:if test="string((string($var239_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var206_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var200_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var231_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var232_result">
												<xsl:for-each select="$var231_RKOrganizationFeatures">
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
												<xsl:when test="string(boolean(string($var232_result))) != 'false'">
													<xsl:for-each select="$var231_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var233_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var234_result">
														<xsl:for-each select="$var233_RBOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var234_result))) != 'false'">
															<xsl:for-each select="$var233_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var235_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var236_result">
																<xsl:for-each select="$var235_RAOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var236_result))) != 'false'">
																	<xsl:for-each select="$var235_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var237_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var238_result">
																		<xsl:for-each select="$var237_KGOrganizationFeatures">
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
																	<xsl:if test="string(boolean(string($var238_result))) != 'false'">
																		<xsl:for-each select="$var237_KGOrganizationFeatures/ns1:KGINN">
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
							<xsl:variable name="var241_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var202_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var240_result">
											<xsl:for-each select="$var200_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var240_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var241_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var202_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var200_RFOrganizationFeatures/ns1:KPP">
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
								<xsl:variable name="var242_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var243_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var244_IdentityCardNumber" select="ns4:IdentityCardNumber"/>
								<xsl:variable name="var245_resultof_exists" select="boolean($var243_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var242_CountryCode)) != 'false'">
												<xsl:for-each select="$var242_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<csdo:IdentityDocKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var245_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var245_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var243_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var246_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var246_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var246_FullIdentityCardName">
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
											<xsl:when test="string(boolean($var244_IdentityCardNumber)) != 'false'">
												<xsl:for-each select="$var244_IdentityCardNumber">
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
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var199_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var199_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var199_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var199_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectBranch">
								<xsl:variable name="var247_CommunicationDetails" select="ns4:CommunicationDetails"/>
								<xsl:variable name="var248_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var249_result">
									<xsl:for-each select="$var248_RFOrganizationFeatures">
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
								<xsl:variable name="var250_resultof_any" select="boolean(string($var249_result))"/>
								<xsl:variable name="var251_result">
									<xsl:for-each select="$var248_RFOrganizationFeatures">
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
								<xsl:variable name="var252_resultof_any" select="boolean(string($var251_result))"/>
								<xsl:variable name="var253_result">
									<xsl:for-each select="$var248_RFOrganizationFeatures">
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
								<xsl:variable name="var254_resultof_any" select="boolean(string($var253_result))"/>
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
										<xsl:variable name="var255_CodeListId" select="ns4:CodeListId"/>
										<csdo:BusinessEntityTypeCode>
											<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var255_CodeListId)) != 'false'"><xsl:for-each select="$var255_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:value-of select="string(ns4:UnifiedCode)"/>
										</csdo:BusinessEntityTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeName">
										<csdo:BusinessEntityTypeName>
											<xsl:value-of select="string(.)"/>
										</csdo:BusinessEntityTypeName>
									</xsl:for-each>
									<xsl:variable name="var265_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var254_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var256_result">
													<xsl:for-each select="$var248_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var256_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var257_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
												<xsl:variable name="var258_result">
													<xsl:for-each select="$var257_KGOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var258_result))) != 'false'">
														<xsl:variable name="var259_result">
															<xsl:for-each select="$var257_KGOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var259_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var265_result) != 'false')) != 'false'">
										<xsl:variable name="var262_val">
											<xsl:choose>
												<xsl:when test="string((string((string($var254_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var248_RFOrganizationFeatures/ns1:OGRN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var260_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var261_result">
														<xsl:for-each select="$var260_KGOrganizationFeatures">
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
													<xsl:if test="string(boolean(string($var261_result))) != 'false'">
														<xsl:for-each select="$var260_KGOrganizationFeatures/ns1:KGOKPO">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var263_" select="string(string-length(string($var262_val)))"/>
										<xsl:variable name="var264_resultof_equal" select="($var263_ = '13')"/>
										<csdo:BusinessEntityId>
											<xsl:if test="string(((string($var264_resultof_equal) != 'false') or (($var263_ = '15') or ($var263_ = '8')))) != 'false'">
												<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var264_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var263_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var263_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string($var262_val)"/>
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
									<xsl:variable name="var287_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var250_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var266_result">
													<xsl:for-each select="$var248_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var266_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var267_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
												<xsl:variable name="var268_result">
													<xsl:for-each select="$var267_RKOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var268_result))) != 'false'">
														<xsl:variable name="var269_result">
															<xsl:for-each select="$var267_RKOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var269_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var270_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
														<xsl:variable name="var271_result">
															<xsl:for-each select="$var270_RBOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var271_result))) != 'false'">
																<xsl:variable name="var272_result">
																	<xsl:for-each select="$var270_RBOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var272_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var273_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																<xsl:variable name="var274_result">
																	<xsl:for-each select="$var273_RAOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var274_result))) != 'false'">
																		<xsl:variable name="var275_result">
																			<xsl:for-each select="$var273_RAOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var275_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var276_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																		<xsl:variable name="var277_result">
																			<xsl:for-each select="$var276_KGOrganizationFeatures">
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
																			<xsl:when test="string(boolean(string($var277_result))) != 'false'">
																				<xsl:variable name="var278_result">
																					<xsl:for-each select="$var276_KGOrganizationFeatures">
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
																				<xsl:value-of select="boolean(string($var278_result))"/>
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
									<xsl:if test="string((string($var287_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var250_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var248_RFOrganizationFeatures/ns1:INN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var279_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var280_result">
														<xsl:for-each select="$var279_RKOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var280_result))) != 'false'">
															<xsl:for-each select="$var279_RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var281_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var282_result">
																<xsl:for-each select="$var281_RBOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var282_result))) != 'false'">
																	<xsl:for-each select="$var281_RBOrganizationFeatures/ns1:UNP">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var283_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var284_result">
																		<xsl:for-each select="$var283_RAOrganizationFeatures">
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
																		<xsl:when test="string(boolean(string($var284_result))) != 'false'">
																			<xsl:for-each select="$var283_RAOrganizationFeatures/ns1:UNN">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var285_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var286_result">
																				<xsl:for-each select="$var285_KGOrganizationFeatures">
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
																			<xsl:if test="string(boolean(string($var286_result))) != 'false'">
																				<xsl:for-each select="$var285_KGOrganizationFeatures/ns1:KGINN">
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
									<xsl:variable name="var289_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var252_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var288_result">
													<xsl:for-each select="$var248_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var288_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var289_result) != 'false')) != 'false'">
										<csdo:TaxRegistrationReasonCode>
											<xsl:if test="string((string((string($var252_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:for-each select="$var248_RFOrganizationFeatures/ns1:KPP">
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
												<csdo:PostCode>
													<xsl:value-of select="string(.)"/>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
									<xsl:for-each select="$var247_CommunicationDetails/ns1:Phone">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var247_CommunicationDetails/ns1:Fax">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var247_CommunicationDetails/ns1:Telex">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var247_CommunicationDetails/ns1:E_mail">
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
								<xsl:variable name="var290_resultof_cast" select="string(.)"/>
								<casdo:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var290_resultof_cast) = 'true') or (normalize-space($var290_resultof_cast) = '1')))"/>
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
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:KTDoutFinancialAdjustingResponsiblePerson">
						<xsl:variable name="var291_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var292_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var293_result">
							<xsl:for-each select="$var292_RFOrganizationFeatures">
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
						<xsl:variable name="var294_resultof_any" select="boolean(string($var293_result))"/>
						<xsl:variable name="var295_result">
							<xsl:for-each select="$var292_RFOrganizationFeatures">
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
						<xsl:variable name="var296_resultof_any" select="boolean(string($var295_result))"/>
						<xsl:variable name="var297_result">
							<xsl:for-each select="$var292_RFOrganizationFeatures">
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
						<xsl:variable name="var298_resultof_any" select="boolean(string($var297_result))"/>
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
								<xsl:variable name="var299_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var299_CodeListId)) != 'false'"><xsl:for-each select="$var299_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var309_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var298_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var300_result">
											<xsl:for-each select="$var292_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var300_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var301_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var302_result">
											<xsl:for-each select="$var301_KGOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var302_result))) != 'false'">
												<xsl:variable name="var303_result">
													<xsl:for-each select="$var301_KGOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var303_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var309_result) != 'false')) != 'false'">
								<xsl:variable name="var306_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var298_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var292_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var304_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var305_result">
												<xsl:for-each select="$var304_KGOrganizationFeatures">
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
											<xsl:if test="string(boolean(string($var305_result))) != 'false'">
												<xsl:for-each select="$var304_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var307_" select="string(string-length(string($var306_val)))"/>
								<xsl:variable name="var308_resultof_equal" select="($var307_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var308_resultof_equal) != 'false') or (($var307_ = '15') or ($var307_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var308_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var307_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var307_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var306_val)"/>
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
							<xsl:variable name="var331_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var296_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var310_result">
											<xsl:for-each select="$var292_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var310_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var311_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var312_result">
											<xsl:for-each select="$var311_RKOrganizationFeatures">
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
											<xsl:when test="string(boolean(string($var312_result))) != 'false'">
												<xsl:variable name="var313_result">
													<xsl:for-each select="$var311_RKOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var313_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var314_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var315_result">
													<xsl:for-each select="$var314_RBOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var315_result))) != 'false'">
														<xsl:variable name="var316_result">
															<xsl:for-each select="$var314_RBOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var316_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var317_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var318_result">
															<xsl:for-each select="$var317_RAOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var318_result))) != 'false'">
																<xsl:variable name="var319_result">
																	<xsl:for-each select="$var317_RAOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var319_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var320_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var321_result">
																	<xsl:for-each select="$var320_KGOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var321_result))) != 'false'">
																		<xsl:variable name="var322_result">
																			<xsl:for-each select="$var320_KGOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var322_result))"/>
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
							<xsl:if test="string((string($var331_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var296_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var292_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var323_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var324_result">
												<xsl:for-each select="$var323_RKOrganizationFeatures">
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
												<xsl:when test="string(boolean(string($var324_result))) != 'false'">
													<xsl:for-each select="$var323_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var325_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var326_result">
														<xsl:for-each select="$var325_RBOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var326_result))) != 'false'">
															<xsl:for-each select="$var325_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var327_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var328_result">
																<xsl:for-each select="$var327_RAOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var328_result))) != 'false'">
																	<xsl:for-each select="$var327_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var329_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var330_result">
																		<xsl:for-each select="$var329_KGOrganizationFeatures">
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
																	<xsl:if test="string(boolean(string($var330_result))) != 'false'">
																		<xsl:for-each select="$var329_KGOrganizationFeatures/ns1:KGINN">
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
							<xsl:variable name="var333_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var294_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var332_result">
											<xsl:for-each select="$var292_RFOrganizationFeatures">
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
										<xsl:value-of select="boolean(string($var332_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var333_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var294_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var292_RFOrganizationFeatures/ns1:KPP">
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
								<xsl:variable name="var334_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var335_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var336_resultof_exists" select="boolean($var335_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var334_CountryCode)) != 'false'">
												<xsl:for-each select="$var334_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<csdo:IdentityDocKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var336_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var336_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var335_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var337_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var337_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var337_FullIdentityCardName">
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
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var291_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var291_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var291_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var291_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectBranch">
								<xsl:variable name="var338_CommunicationDetails" select="ns4:CommunicationDetails"/>
								<xsl:variable name="var339_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var340_result">
									<xsl:for-each select="$var339_RFOrganizationFeatures">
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
								<xsl:variable name="var341_resultof_any" select="boolean(string($var340_result))"/>
								<xsl:variable name="var342_result">
									<xsl:for-each select="$var339_RFOrganizationFeatures">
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
								<xsl:variable name="var343_resultof_any" select="boolean(string($var342_result))"/>
								<xsl:variable name="var344_result">
									<xsl:for-each select="$var339_RFOrganizationFeatures">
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
								<xsl:variable name="var345_resultof_any" select="boolean(string($var344_result))"/>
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
										<xsl:variable name="var346_CodeListId" select="ns4:CodeListId"/>
										<csdo:BusinessEntityTypeCode>
											<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var346_CodeListId)) != 'false'"><xsl:for-each select="$var346_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:value-of select="string(ns4:UnifiedCode)"/>
										</csdo:BusinessEntityTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeName">
										<csdo:BusinessEntityTypeName>
											<xsl:value-of select="string(.)"/>
										</csdo:BusinessEntityTypeName>
									</xsl:for-each>
									<xsl:variable name="var356_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var345_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var347_result">
													<xsl:for-each select="$var339_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var347_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var348_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
												<xsl:variable name="var349_result">
													<xsl:for-each select="$var348_KGOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var349_result))) != 'false'">
														<xsl:variable name="var350_result">
															<xsl:for-each select="$var348_KGOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var350_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var356_result) != 'false')) != 'false'">
										<xsl:variable name="var353_val">
											<xsl:choose>
												<xsl:when test="string((string((string($var345_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var339_RFOrganizationFeatures/ns1:OGRN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var351_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var352_result">
														<xsl:for-each select="$var351_KGOrganizationFeatures">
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
													<xsl:if test="string(boolean(string($var352_result))) != 'false'">
														<xsl:for-each select="$var351_KGOrganizationFeatures/ns1:KGOKPO">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var354_" select="string(string-length(string($var353_val)))"/>
										<xsl:variable name="var355_resultof_equal" select="($var354_ = '13')"/>
										<csdo:BusinessEntityId>
											<xsl:if test="string(((string($var355_resultof_equal) != 'false') or (($var354_ = '15') or ($var354_ = '8')))) != 'false'">
												<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var355_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var354_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var354_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string($var353_val)"/>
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
									<xsl:variable name="var378_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var343_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var357_result">
													<xsl:for-each select="$var339_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var357_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var358_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
												<xsl:variable name="var359_result">
													<xsl:for-each select="$var358_RKOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var359_result))) != 'false'">
														<xsl:variable name="var360_result">
															<xsl:for-each select="$var358_RKOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var360_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var361_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
														<xsl:variable name="var362_result">
															<xsl:for-each select="$var361_RBOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var362_result))) != 'false'">
																<xsl:variable name="var363_result">
																	<xsl:for-each select="$var361_RBOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var363_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var364_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																<xsl:variable name="var365_result">
																	<xsl:for-each select="$var364_RAOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var365_result))) != 'false'">
																		<xsl:variable name="var366_result">
																			<xsl:for-each select="$var364_RAOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var366_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var367_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																		<xsl:variable name="var368_result">
																			<xsl:for-each select="$var367_KGOrganizationFeatures">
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
																			<xsl:when test="string(boolean(string($var368_result))) != 'false'">
																				<xsl:variable name="var369_result">
																					<xsl:for-each select="$var367_KGOrganizationFeatures">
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
																				<xsl:value-of select="boolean(string($var369_result))"/>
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
									<xsl:if test="string((string($var378_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var343_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var339_RFOrganizationFeatures/ns1:INN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var370_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var371_result">
														<xsl:for-each select="$var370_RKOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var371_result))) != 'false'">
															<xsl:for-each select="$var370_RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var372_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var373_result">
																<xsl:for-each select="$var372_RBOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var373_result))) != 'false'">
																	<xsl:for-each select="$var372_RBOrganizationFeatures/ns1:UNP">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var374_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var375_result">
																		<xsl:for-each select="$var374_RAOrganizationFeatures">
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
																		<xsl:when test="string(boolean(string($var375_result))) != 'false'">
																			<xsl:for-each select="$var374_RAOrganizationFeatures/ns1:UNN">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var376_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var377_result">
																				<xsl:for-each select="$var376_KGOrganizationFeatures">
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
																			<xsl:if test="string(boolean(string($var377_result))) != 'false'">
																				<xsl:for-each select="$var376_KGOrganizationFeatures/ns1:KGINN">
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
									<xsl:variable name="var380_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var341_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var379_result">
													<xsl:for-each select="$var339_RFOrganizationFeatures">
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
												<xsl:value-of select="boolean(string($var379_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var380_result) != 'false')) != 'false'">
										<csdo:TaxRegistrationReasonCode>
											<xsl:if test="string((string((string($var341_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:for-each select="$var339_RFOrganizationFeatures/ns1:KPP">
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
												<csdo:PostCode>
													<xsl:value-of select="string(.)"/>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
									<xsl:for-each select="$var338_CommunicationDetails/ns1:Phone">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var338_CommunicationDetails/ns1:Fax">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var338_CommunicationDetails/ns1:Telex">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var338_CommunicationDetails/ns1:E_mail">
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
								<xsl:variable name="var381_resultof_cast" select="string(.)"/>
								<casdo:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var381_resultof_cast) = 'true') or (normalize-space($var381_resultof_cast) = '1')))"/>
								</casdo:EqualIndicator>
							</xsl:for-each>
						</cacdo:FinancialSettlementSubjectDetails>
					</xsl:for-each>
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns0:TotalCustCost">
						<xsl:variable name="var382_CustCostCurrencyCode" select="$var92_KDToutCUGoodsShipment/ns0:CustCostCurrencyCode"/>
						<casdo:CustomsValueAmount>
							<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var382_CustCostCurrencyCode)) != 'false'"><xsl:for-each select="$var382_CustCostCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:CustomsValueAmount>
					</xsl:for-each>
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:PreviousTotalCustomsAmount">
						<casdo:CustomsValuePreviousAmount>
							<xsl:attribute name="currencyCode">RUB</xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:CustomsValuePreviousAmount>
					</xsl:for-each>
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns0:TotalCustomsValueAmount">
						<xsl:variable name="var10_CustCostCurrencyCode" select="$var92_KDToutCUGoodsShipment/ns0:CustCostCurrencyCode"/>
						<casdo:TotalCustomsValueAmount>
							<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var10_CustCostCurrencyCode)) != 'false'"><xsl:for-each select="$var10_CustCostCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:TotalCustomsValueAmount>
					</xsl:for-each>
					<xsl:if test="string((((string($var101_resultof_exists) != 'false') or (string($var99_resultof_exists) != 'false')) or (string($var100_resultof_exists) != 'false'))) != 'false'">
						<cacdo:OriginCountryDetails>
							<casdo:CACountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string((string($var101_resultof_exists) != 'false')) != 'false'">
										<xsl:for-each select="$var96_OriginCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'00'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:CACountryCode>
							<xsl:if test="string((string($var99_resultof_exists) != 'false')) != 'false'">
								<casdo:ShortCountryName>
									<xsl:if test="string((string($var99_resultof_exists) != 'false')) != 'false'">
										<xsl:for-each select="$var95_OriginCountryName">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</casdo:ShortCountryName>
							</xsl:if>
							<xsl:if test="string((string($var100_resultof_exists) != 'false')) != 'false'">
								<csdo:TerritoryCode>
									<xsl:if test="string((string($var100_resultof_exists) != 'false')) != 'false'">
										<xsl:for-each select="$var94_RBOriginCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TerritoryCode>
							</xsl:if>
						</cacdo:OriginCountryDetails>
					</xsl:if>
					<xsl:variable name="var406.1_result">
						<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:variable name="var407.1_result">
						<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
					<xsl:if test="string((boolean(string($var406.1_result)) or boolean(string($var407.1_result)))) != 'false'">
						<cacdo:TransactionNatureDetails>
							<xsl:for-each select="$var97_KDToutCUMainContractTerms/ns0:DealNatureCode">
								<casdo:TransactionNatureCode>
									<xsl:value-of select="string(.)"/>
								</casdo:TransactionNatureCode>
							</xsl:for-each>
							<xsl:for-each select="$var97_KDToutCUMainContractTerms/ns0:DealFeatureCode">
								<casdo:TransactionFeatureCode>
									<xsl:value-of select="string(.)"/>
								</casdo:TransactionFeatureCode>
							</xsl:for-each>
						</cacdo:TransactionNatureDetails>
					</xsl:if>
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:KTDoutConsigment">
						<xsl:variable name="var383_ContainerIndicator" select="ns0:ContainerIndicator"/>
						<xsl:variable name="var385_val">
							<xsl:choose>
								<xsl:when test="string(boolean($var383_ContainerIndicator)) != 'false'">
									<xsl:for-each select="$var383_ContainerIndicator">
										<xsl:variable name="var384_resultof_cast" select="string(.)"/>
										<xsl:value-of select="string(((normalize-space($var384_resultof_cast) = 'true') or (normalize-space($var384_resultof_cast) = '1')))"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'false'"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<cacdo:GDConsignmentDetails>
							<casdo:ContainerIndicator>
								<xsl:value-of select="string(((normalize-space(string($var385_val)) = 'true') or (normalize-space(string($var385_val)) = '1')))"/>
							</casdo:ContainerIndicator>
							<xsl:for-each select="ns2:KDToutBorderTransport">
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
										<xsl:variable name="var386_TransportIdentifier" select="ns1:TransportIdentifier"/>
										<cacdo:TransportMeansRegistrationIdDetails>
											<csdo:TransportMeansRegId>
												<xsl:for-each select="ns1:TransportMeansNationalityCode">
													<xsl:variable name="var412_resultof_cast" select="string(.)"/>
													<xsl:attribute name="countryCode"><xsl:choose><xsl:when test="string(($var412_resultof_cast = '00')) != 'false'"><xsl:value-of select="'AA'"/></xsl:when><xsl:otherwise><xsl:value-of select="$var412_resultof_cast"/></xsl:otherwise></xsl:choose></xsl:attribute>
												</xsl:for-each>
												<xsl:choose>
													<xsl:when test="string(boolean($var386_TransportIdentifier)) != 'false'">
														<xsl:for-each select="$var386_TransportIdentifier">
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
									<!--xsl:for-each select="ns2:NameObject">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'PlaceName'"/>
											<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
											<xsl:with-param name="nodePrefix" select="'casdo'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'120'"/>
										</xsl:call-template>
									</xsl:for-each-->
								</cacdo:BorderTransportDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:KDToutDepartureArrivalTransport">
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
										<xsl:variable name="var387_TransportIdentifier" select="ns1:TransportIdentifier"/>
										<cacdo:TransportMeansRegistrationIdDetails>
											<csdo:TransportMeansRegId>
												<xsl:for-each select="ns1:TransportMeansNationalityCode">
													<xsl:variable name="var414_resultof_cast" select="string(.)"/>
													<xsl:attribute name="countryCode"><xsl:choose><xsl:when test="string(($var414_resultof_cast = '00')) != 'false'"><xsl:value-of select="'AA'"/></xsl:when><xsl:otherwise><xsl:value-of select="$var414_resultof_cast"/></xsl:otherwise></xsl:choose></xsl:attribute>
												</xsl:for-each>
												<xsl:choose>
													<xsl:when test="string(boolean($var387_TransportIdentifier)) != 'false'">
														<xsl:for-each select="$var387_TransportIdentifier">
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
									<!--xsl:for-each select="ns2:NameObject">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'PlaceName'"/>
											<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
											<xsl:with-param name="nodePrefix" select="'casdo'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'120'"/>
										</xsl:call-template>
									</xsl:for-each-->
								</cacdo:ArrivalDepartureTransportDetails>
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
										<xsl:variable name="var392_resultof_cast" select="string(.)"/>
										<xsl:variable name="var393_resultof_equal" select="($var392_resultof_cast = '643')"/>
										<xsl:if test="string(((string($var393_resultof_equal) != 'false') or (($var392_resultof_cast = '398') or (($var392_resultof_cast = '112') or (($var392_resultof_cast = '051') or ($var392_resultof_cast = '417')))))) != 'false'">
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:choose>
													<xsl:when test="string((string($var393_resultof_equal) != 'false')) != 'false'">
														<xsl:value-of select="'RU'"/>
													</xsl:when>
													<xsl:when test="string(($var392_resultof_cast = '398')) != 'false'">
														<xsl:value-of select="'KZ'"/>
													</xsl:when>
													<xsl:when test="string(($var392_resultof_cast = '112')) != 'false'">
														<xsl:value-of select="'BY'"/>
													</xsl:when>
													<xsl:when test="string(($var392_resultof_cast = '051')) != 'false'">
														<xsl:value-of select="'AM'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:if test="string(($var392_resultof_cast = '417')) != 'false'">
															<xsl:value-of select="'KG'"/>
														</xsl:if>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:UnifiedCountryCode>
										</xsl:if>
									</xsl:for-each>
								</cacdo:BorderCustomsOfficeDetails>
							</xsl:for-each>
						</cacdo:GDConsignmentDetails>
					</xsl:for-each>
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:KDTGoodsLocation[(string(position()) = '1')]">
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
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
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
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:KDToutGoods">
						<xsl:variable name="var15_cur" select="."/>
						<xsl:variable name="var398_RBOriginCountryCode" select="ns0:RBOriginCountryCode"/>
						<xsl:variable name="var399_OriginCountryCode" select="ns0:OriginCountryCode"/>
						<xsl:variable name="var400_GoodsDescription" select="ns0:GoodsDescription"/>
						<xsl:variable name="var401_DeliveryTimeEND" select="ns0:DeliveryTimeEND"/>
						<xsl:variable name="var402_OriginCountryName" select="ns0:OriginCountryName"/>
						<xsl:variable name="var403_DeliveryTime" select="ns0:DeliveryTime"/>
						<xsl:variable name="var404_resultof_exists" select="boolean($var403_DeliveryTime)"/>
						<xsl:variable name="var405_resultof_exists" select="boolean($var402_OriginCountryName)"/>
						<xsl:variable name="var406_resultof_exists" select="boolean($var401_DeliveryTimeEND)"/>
						<xsl:variable name="var407_resultof_exists" select="boolean($var399_OriginCountryCode)"/>
						<xsl:variable name="var408_resultof_exists" select="boolean($var398_RBOriginCountryCode)"/>
						<xsl:variable name="var438.1_OilField" select="ns0:OilField"/>
						<xsl:variable name="var439.1_QuantityFact" select="ns0:QuantityFact"/>
						<xsl:variable name="var442.1_TNVEDContract" select="ns0:TNVEDContract"/>
						<xsl:variable name="var441.1_ElectricalEnergReceived" select="ns2:ElectricalEnergReceived"/>
						<xsl:variable name="var437.1_ElectricalEnergGiven" select="ns2:ElectricalEnergGiven"/>
						<xsl:variable name="var5_ChangeCode" select="ns2:ChangeCode"/>
						<xsl:variable name="var6_resultof_exists" select="boolean($var5_ChangeCode)"/>
						<cacdo:GDGoodsItemDetails>
							<casdo:ConsignmentItemOrdinal>
								<xsl:value-of select="string(number(string(ns0:GoodsNumeric)))"/>
							</casdo:ConsignmentItemOrdinal>
							<xsl:for-each select="ns0:GoodsTNVEDCode">
								<csdo:CommodityCode>
									<xsl:value-of select="string(.)"/>
								</csdo:CommodityCode>
							</xsl:for-each>
							<xsl:choose>
								<xsl:when test="string(boolean($var400_GoodsDescription)) != 'false'">
									<xsl:for-each select="$var400_GoodsDescription">
										<casdo:GoodsDescriptionText>
											<xsl:value-of select="string(.)"/>
										</casdo:GoodsDescriptionText>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<casdo:GoodsDescriptionText>не указано</casdo:GoodsDescriptionText>
								</xsl:otherwise>
							</xsl:choose>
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
								<xsl:variable name="var409_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:GoodsMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var409_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var409_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<xsl:for-each select="ns2:KDTGoodsNumeric">
								<casdo:GDCConsignmentItemOrdinal>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:GDCConsignmentItemOrdinal>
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
							<!--xsl:for-each select="ns0:IntellectPropertySign">
								<casdo:IPOSignCode>
									<xsl:value-of select="string(.)"/>
								</casdo:IPOSignCode>
							</xsl:for-each-->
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
							<xsl:for-each select="ns2:SupplementaryGoodsQuantity1">
								<xsl:variable name="var411_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:AddGoodsMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var411_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var411_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
									<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var8_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var8_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
								</casdo:TotalGrossMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns2:TotalNetMassMeasure">
								<xsl:variable name="var9_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<casdo:TotalNetMassMeasure>
									<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var9_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var9_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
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
											<xsl:if test="string(((((((((( boolean($var461_TradeMark)) or boolean($var455_ProductionPlaceName)) or boolean($var456_GoodsMarking)) or boolean($var462_GoodsSort)) or boolean($var457_GoodsStandard)) or boolean($var460_GoodsMark)) or boolean($var453_GoodsModel)) or boolean($var452_DateIssue)) or boolean($var459_SerialNumber))) != 'false'">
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
													<!--xsl:for-each select="ns0:ContractVolumeMeasure">
														<xsl:variable name="var13_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
														<casdo:ContractVolumeMeasure>
															<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var13_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var13_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'113'"/></xsl:otherwise></xsl:choose></xsl:attribute>
															<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
															<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
														</casdo:ContractVolumeMeasure>
													</xsl:for-each-->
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
												<xsl:variable name="var413_MeasureUnitQualifierCode" select="ns0:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var413_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var413_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
								<xsl:variable name="var465.1_MarkCode" select="ns0:MarkCode"/>
								<xsl:variable name="var466.1_Model" select="ns0:Model"/>
								<xsl:variable name="var467.1_Mark" select="ns0:Mark"/>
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
									<xsl:if test="string(((boolean($var465.1_MarkCode) or boolean($var466.1_Model)) or boolean($var467.1_Mark))) != 'false'">
										<cacdo:VehicleModelDetails>
											<xsl:for-each select="$var465.1_MarkCode">
												<csdo:VehicleMakeCode>
													<xsl:attribute name="codeListId">2025</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:VehicleMakeCode>
											</xsl:for-each>
											<xsl:for-each select="$var467.1_Mark">
												<csdo:VehicleMakeName>
													<xsl:value-of select="string(.)"/>
												</csdo:VehicleMakeName>
											</xsl:for-each>
											<xsl:for-each select="$var466.1_Model">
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
										<xsl:variable name="var414_PalleteCode" select="ns0:PalleteCode"/>
										<xsl:variable name="var415_InfoKindCode" select="ns0:InfoKindCode"/>
										<cacdo:PackagePalletDetails>
											<casdo:CargoPackageInfoKindCode>
												<xsl:choose>
													<xsl:when test="string(boolean($var415_InfoKindCode)) != 'false'">
														<xsl:for-each select="$var415_InfoKindCode">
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
													<xsl:when test="string(boolean($var414_PalleteCode)) != 'false'">
														<xsl:for-each select="$var414_PalleteCode">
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
							<xsl:if test="string(((string($var404_resultof_exists) != 'false') or (string($var406_resultof_exists) != 'false'))) != 'false'">
								<cacdo:PeriodDateDetails>
									<csdo:StartDate>
										<xsl:choose>
											<xsl:when test="string((string($var404_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var403_DeliveryTime">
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
											<xsl:when test="string((string($var406_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var401_DeliveryTimeEND">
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
							<xsl:if test="string(((boolean($var439.1_QuantityFact) or boolean($var438.1_OilField)) or boolean($var442.1_TNVEDContract))) != 'false'">
								<cacdo:PipelineGoodsDetails>
									<xsl:for-each select="$var439.1_QuantityFact">
										<xsl:variable name="var470.1_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<casdo:OilTransferMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var470.1_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var470.1_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
										</casdo:OilTransferMeasure>
									</xsl:for-each>
									<xsl:for-each select="$var438.1_OilField">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'PlaceName'"/>
											<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
											<xsl:with-param name="nodePrefix" select="'casdo'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'120'"/>
										</xsl:call-template>
									</xsl:for-each>
									<xsl:for-each select="$var442.1_TNVEDContract">
										<csdo:CommodityCode>
											<xsl:value-of select="string(.)"/>
										</csdo:CommodityCode>
									</xsl:for-each>
								</cacdo:PipelineGoodsDetails>
							</xsl:if>
							<xsl:if test="string((boolean($var441.1_ElectricalEnergReceived) or boolean($var437.1_ElectricalEnergGiven))) != 'false'">
								<cacdo:ElectricPowerTransferDetails>
									<xsl:for-each select="$var437.1_ElectricalEnergGiven[(string(position()) = '1')]">
										<xsl:variable name="var471.1_QualifierCode" select="ns0:QualifierCode"/>
										<casdo:ExportElectricPowerMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var471.1_QualifierCode)) != 'false'"><xsl:for-each select="$var471.1_QualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'246'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:ElectricalEnergyQuantity)))"/>
										</casdo:ExportElectricPowerMeasure>
									</xsl:for-each>
									<xsl:for-each select="$var441.1_ElectricalEnergReceived[(string(position()) = '1')]">
										<xsl:variable name="var472.1_QualifierCode" select="ns0:QualifierCode"/>
										<casdo:ImportElectricPowerMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var472.1_QualifierCode)) != 'false'"><xsl:for-each select="$var472.1_QualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'246'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
										<xsl:variable name="var419_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<cacdo:GoodsMeasureDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var419_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var419_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
												<xsl:variable name="var458_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
												<xsl:variable name="var475_SerialNumber" select="ns0:SerialNumber"/>
												<xsl:variable name="var476_TradeMark" select="ns0:TradeMark"/>
												<xsl:variable name="var477_GoodsMark" select="ns0:GoodsMark"/>
												<xsl:variable name="var478_GoodsSort" select="ns0:GoodsSort"/>
												<xsl:variable name="var480_DateIssue" select="ns0:DateIssue"/>
												<xsl:variable name="var481_GoodsStandard" select="ns0:GoodsStandard"/>
												<xsl:variable name="var482_GoodsModel" select="ns0:GoodsModel"/>
												<xsl:variable name="var483_Manufacturer" select="ns0:Manufacturer"/>
												<xsl:variable name="var484_ProductionPlaceName" select="ns0:ProductionPlaceName"/>
												<xsl:variable name="var485_GoodsMarking" select="ns0:GoodsMarking"/>
												<xsl:variable name="var463_Dimensions" select="ns0:Dimensions"/>
												<cacdo:CommodityGroupItemDetails>
													<xsl:if test="string(((((((((( boolean($var476_TradeMark)) or boolean($var484_ProductionPlaceName)) or boolean($var477_GoodsMark)) or boolean($var485_GoodsMarking)) or boolean($var478_GoodsSort)) or boolean($var482_GoodsModel)) or boolean($var481_GoodsStandard)) or boolean($var475_SerialNumber)) or boolean($var480_DateIssue))) != 'false'">
														<xsl:for-each select="ns0:RecordId">
															<casdo:LineId>
																<xsl:value-of select="string(.)"/>
															</casdo:LineId>
														</xsl:for-each>
														<cacdo:CommodityDescriptionDetails>
															<xsl:for-each select="$var476_TradeMark">
																<casdo:TradeMarkName>
																	<xsl:value-of select="string(.)"/>
																</casdo:TradeMarkName>
															</xsl:for-each>
															<xsl:for-each select="$var484_ProductionPlaceName">
																<casdo:ProductionPlaceName>
																	<xsl:value-of select="string(.)"/>
																</casdo:ProductionPlaceName>
															</xsl:for-each>
															<xsl:for-each select="$var477_GoodsMark">
																<csdo:ProductMarkName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductMarkName>
															</xsl:for-each>
															<xsl:for-each select="$var482_GoodsModel">
																<csdo:ProductModelName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductModelName>
															</xsl:for-each>
															<xsl:for-each select="$var485_GoodsMarking">
																<csdo:ProductId>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductId>
															</xsl:for-each>
															<xsl:for-each select="$var478_GoodsSort">
																<csdo:ProductSortName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductSortName>
															</xsl:for-each>
															<xsl:for-each select="$var481_GoodsStandard">
																<casdo:StandardName>
																	<xsl:value-of select="substring(string(.), '1', '40')"/>
																</casdo:StandardName>
															</xsl:for-each>
															<xsl:for-each select="$var475_SerialNumber">
																<csdo:ProductInstanceId>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductInstanceId>
															</xsl:for-each>
															<xsl:for-each select="$var480_DateIssue">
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
															<!--xsl:for-each select="ns0:ContractVolumeMeasure">
																<xsl:variable name="var13_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																<casdo:ContractVolumeMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var13_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var13_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'113'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																</casdo:ContractVolumeMeasure>
															</xsl:for-each-->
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
														<xsl:variable name="var413_MeasureUnitQualifierCode" select="ns0:MeasureUnitQualifierCode"/>
														<cacdo:GoodsMeasureDetails>
															<casdo:GoodsMeasure>
																<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var413_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var413_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<xsl:for-each select="ns2:KDToutCustomsConditions">
								<xsl:variable name="var421_ProcessingProduct" select="ns3:ProcessingProduct"/>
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
										<xsl:variable name="var422_CommunicationDetails" select="ns4:CommunicationDetails"/>
										<xsl:variable name="var423_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
										<xsl:variable name="var424_result">
											<xsl:for-each select="$var423_RFOrganizationFeatures">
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
										<xsl:variable name="var425_resultof_any" select="boolean(string($var424_result))"/>
										<xsl:variable name="var426_result">
											<xsl:for-each select="$var423_RFOrganizationFeatures">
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
										<xsl:variable name="var427_resultof_any" select="boolean(string($var426_result))"/>
										<xsl:variable name="var428_result">
											<xsl:for-each select="$var423_RFOrganizationFeatures">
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
										<xsl:variable name="var429_resultof_any" select="boolean(string($var428_result))"/>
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
												<xsl:variable name="var430_CodeListId" select="ns4:CodeListId"/>
												<csdo:BusinessEntityTypeCode>
													<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var430_CodeListId)) != 'false'"><xsl:for-each select="$var430_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
													<xsl:value-of select="string(ns4:UnifiedCode)"/>
												</csdo:BusinessEntityTypeCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:BusinessEntityTypeName">
												<csdo:BusinessEntityTypeName>
													<xsl:value-of select="string(.)"/>
												</csdo:BusinessEntityTypeName>
											</xsl:for-each>
											<xsl:variable name="var440_result">
												<xsl:choose>
													<xsl:when test="string((string((string($var427_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var431_result">
															<xsl:for-each select="$var423_RFOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var431_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var432_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
														<xsl:variable name="var433_result">
															<xsl:for-each select="$var432_KGOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var433_result))) != 'false'">
																<xsl:variable name="var434_result">
																	<xsl:for-each select="$var432_KGOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var434_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="false()"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var440_result) != 'false')) != 'false'">
												<xsl:variable name="var437_val">
													<xsl:choose>
														<xsl:when test="string((string((string($var427_resultof_any) != 'false')) != 'false')) != 'false'">
															<xsl:for-each select="$var423_RFOrganizationFeatures/ns1:OGRN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var435_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
															<xsl:variable name="var436_result">
																<xsl:for-each select="$var435_KGOrganizationFeatures">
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
															<xsl:if test="string(boolean(string($var436_result))) != 'false'">
																<xsl:for-each select="$var435_KGOrganizationFeatures/ns1:KGOKPO">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:variable>
												<xsl:variable name="var438_" select="string(string-length(string($var437_val)))"/>
												<xsl:variable name="var439_resultof_equal" select="($var438_ = '13')"/>
												<csdo:BusinessEntityId>
													<xsl:if test="string(((string($var439_resultof_equal) != 'false') or (($var438_ = '15') or ($var438_ = '8')))) != 'false'">
														<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var439_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var438_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var438_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
													</xsl:if>
													<xsl:value-of select="string($var437_val)"/>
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
											<xsl:variable name="var462_result">
												<xsl:choose>
													<xsl:when test="string((string((string($var425_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var441_result">
															<xsl:for-each select="$var423_RFOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var441_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var442_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
														<xsl:variable name="var443_result">
															<xsl:for-each select="$var442_RKOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var443_result))) != 'false'">
																<xsl:variable name="var444_result">
																	<xsl:for-each select="$var442_RKOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var444_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var445_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
																<xsl:variable name="var446_result">
																	<xsl:for-each select="$var445_RBOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var446_result))) != 'false'">
																		<xsl:variable name="var447_result">
																			<xsl:for-each select="$var445_RBOrganizationFeatures">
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
																		<xsl:value-of select="boolean(string($var447_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var448_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																		<xsl:variable name="var449_result">
																			<xsl:for-each select="$var448_RAOrganizationFeatures">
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
																			<xsl:when test="string(boolean(string($var449_result))) != 'false'">
																				<xsl:variable name="var450_result">
																					<xsl:for-each select="$var448_RAOrganizationFeatures">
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
																				<xsl:value-of select="boolean(string($var450_result))"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:variable name="var451_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																				<xsl:variable name="var452_result">
																					<xsl:for-each select="$var451_KGOrganizationFeatures">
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
																					<xsl:when test="string(boolean(string($var452_result))) != 'false'">
																						<xsl:variable name="var453_result">
																							<xsl:for-each select="$var451_KGOrganizationFeatures">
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
																						<xsl:value-of select="boolean(string($var453_result))"/>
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
											<xsl:if test="string((string($var462_result) != 'false')) != 'false'">
												<csdo:TaxpayerId>
													<xsl:choose>
														<xsl:when test="string((string((string($var425_resultof_any) != 'false')) != 'false')) != 'false'">
															<xsl:for-each select="$var423_RFOrganizationFeatures/ns1:INN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var454_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
															<xsl:variable name="var455_result">
																<xsl:for-each select="$var454_RKOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var455_result))) != 'false'">
																	<xsl:for-each select="$var454_RKOrganizationFeatures/ns1:BIN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var456_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
																	<xsl:variable name="var457_result">
																		<xsl:for-each select="$var456_RBOrganizationFeatures">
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
																		<xsl:when test="string(boolean(string($var457_result))) != 'false'">
																			<xsl:for-each select="$var456_RBOrganizationFeatures/ns1:UNP">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var458_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																			<xsl:variable name="var459_result">
																				<xsl:for-each select="$var458_RAOrganizationFeatures">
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
																				<xsl:when test="string(boolean(string($var459_result))) != 'false'">
																					<xsl:for-each select="$var458_RAOrganizationFeatures/ns1:UNN">
																						<xsl:value-of select="string(.)"/>
																					</xsl:for-each>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:variable name="var460_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																					<xsl:variable name="var461_result">
																						<xsl:for-each select="$var460_KGOrganizationFeatures">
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
																					<xsl:if test="string(boolean(string($var461_result))) != 'false'">
																						<xsl:for-each select="$var460_KGOrganizationFeatures/ns1:KGINN">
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
											<xsl:variable name="var464_result">
												<xsl:choose>
													<xsl:when test="string((string((string($var429_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var463_result">
															<xsl:for-each select="$var423_RFOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var463_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var464_result) != 'false')) != 'false'">
												<csdo:TaxRegistrationReasonCode>
													<xsl:if test="string((string((string($var429_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:for-each select="$var423_RFOrganizationFeatures/ns1:KPP">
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
												<xsl:variable name="var465_CountryCode" select="ns4:CountryCode"/>
												<xsl:variable name="var466_IdentityCardName" select="ns4:IdentityCardName"/>
												<xsl:variable name="var467_resultof_exists" select="boolean($var466_IdentityCardName)"/>
												<ccdo:IdentityDocV3Details>
													<csdo:UnifiedCountryCode>
														<xsl:attribute name="codeListId">2021</xsl:attribute>
														<xsl:choose>
															<xsl:when test="string(boolean($var465_CountryCode)) != 'false'">
																<xsl:for-each select="$var465_CountryCode">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="'AA'"/>
															</xsl:otherwise>
														</xsl:choose>
													</csdo:UnifiedCountryCode>
													<xsl:for-each select="ns4:IdentityCardCode">
														<csdo:IdentityDocKindCode>
															<xsl:value-of select="string(.)"/>
														</csdo:IdentityDocKindCode>
													</xsl:for-each>
													<xsl:if test="string(((string($var467_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
														<csdo:DocKindName>
															<xsl:choose>
																<xsl:when test="string((string($var467_resultof_exists) != 'false')) != 'false'">
																	<xsl:for-each select="$var466_IdentityCardName">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var468_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
																	<xsl:if test="string(boolean($var468_FullIdentityCardName)) != 'false'">
																		<xsl:for-each select="$var468_FullIdentityCardName">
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
														<csdo:PostCode>
															<xsl:value-of select="string(.)"/>
														</csdo:PostCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:PostOfficeBoxId">
														<csdo:PostOfficeBoxId>
															<xsl:value-of select="string(.)"/>
														</csdo:PostOfficeBoxId>
													</xsl:for-each>
												</ccdo:SubjectAddressDetails>
											</xsl:for-each>
											<xsl:for-each select="$var422_CommunicationDetails/ns1:Phone">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
											<xsl:for-each select="$var422_CommunicationDetails/ns1:Fax">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
											<xsl:for-each select="$var422_CommunicationDetails/ns1:Telex">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
											<xsl:for-each select="$var422_CommunicationDetails/ns1:E_mail">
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
														<csdo:PostCode>
															<xsl:value-of select="string(.)"/>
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
										<xsl:for-each select="$var421_ProcessingProduct/ns0:GoodsTNVEDCode">
											<csdo:CommodityCode>
												<xsl:value-of select="string(.)"/>
											</csdo:CommodityCode>
										</xsl:for-each>
										<xsl:for-each select="$var421_ProcessingProduct/ns0:GoodsDescription">
											<casdo:GoodsDescriptionText>
												<xsl:value-of select="string(.)"/>
											</casdo:GoodsDescriptionText>
										</xsl:for-each>
										<xsl:for-each select="$var421_ProcessingProduct/ns0:ProcessingGoodsQuantity">
											<xsl:variable name="var469_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
											<cacdo:GoodsMeasureDetails>
												<casdo:GoodsMeasure>
													<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var469_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var469_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
												<xsl:variable name="var470_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var470_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var470_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
												<xsl:variable name="var471_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var471_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var471_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
								<xsl:variable name="var472_DeliveryTerms" select="ns0:DeliveryTerms"/>
								<xsl:variable name="var473_ForeignTradeConsignee" select="ns0:ForeignTradeConsignee"/>
								<xsl:variable name="var474_RFOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var475_result">
									<xsl:for-each select="$var474_RFOrganizationFeatures">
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
								<xsl:variable name="var476_resultof_any" select="boolean(string($var475_result))"/>
								<xsl:variable name="var477_result">
									<xsl:for-each select="$var474_RFOrganizationFeatures">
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
								<xsl:variable name="var478_resultof_any" select="boolean(string($var477_result))"/>
								<xsl:variable name="var479_result">
									<xsl:for-each select="$var474_RFOrganizationFeatures">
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
								<xsl:variable name="var480_resultof_any" select="boolean(string($var479_result))"/>
								<cacdo:ForeignTradeContractDetails>
									<cacdo:ForeignTradeConsigneeDetails>
										<xsl:for-each select="$var473_ForeignTradeConsignee/ns0:CountryA2Code">
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:value-of select="string(.)"/>
											</csdo:UnifiedCountryCode>
										</xsl:for-each>
										<xsl:for-each select="$var473_ForeignTradeConsignee/ns1:OrganizationName">
											<csdo:SubjectName>
												<xsl:value-of select="string(.)"/>
											</csdo:SubjectName>
										</xsl:for-each>
										<xsl:for-each select="$var473_ForeignTradeConsignee/ns1:ShortName">
											<csdo:SubjectBriefName>
												<xsl:value-of select="string(.)"/>
											</csdo:SubjectBriefName>
										</xsl:for-each>
										<xsl:for-each select="$var473_ForeignTradeConsignee/ns0:BusinessEntityTypeCode">
											<xsl:variable name="var481_CodeListId" select="ns0:CodeListId"/>
											<csdo:BusinessEntityTypeCode>
												<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var481_CodeListId)) != 'false'"><xsl:for-each select="$var481_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
												<xsl:value-of select="string(ns0:UnifiedCode)"/>
											</csdo:BusinessEntityTypeCode>
										</xsl:for-each>
										<xsl:if test="string(boolean($var473_ForeignTradeConsignee/ns0:BusinessEntityTypeName)) != 'false'">
											<csdo:BusinessEntityTypeName>
												<xsl:call-template name="ConcatBy">
													<xsl:with-param name="nodeParent" select="$var473_ForeignTradeConsignee"/>
													<xsl:with-param name="nodeName" select="'BusinessEntityTypeName'"/>
													<xsl:with-param name="chunkSize" select="'300'"/>
												</xsl:call-template>
											</csdo:BusinessEntityTypeName>
										</xsl:if>
										<xsl:variable name="var491_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var480_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var482_result">
														<xsl:for-each select="$var474_RFOrganizationFeatures">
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
													<xsl:value-of select="boolean(string($var482_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var483_KGOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var484_result">
														<xsl:for-each select="$var483_KGOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var484_result))) != 'false'">
															<xsl:variable name="var485_result">
																<xsl:for-each select="$var483_KGOrganizationFeatures">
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
															<xsl:value-of select="boolean(string($var485_result))"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="false()"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var491_result) != 'false')) != 'false'">
											<xsl:variable name="var488_val">
												<xsl:choose>
													<xsl:when test="string((string((string($var480_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:for-each select="$var474_RFOrganizationFeatures/ns1:OGRN">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var486_KGOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
														<xsl:variable name="var487_result">
															<xsl:for-each select="$var486_KGOrganizationFeatures">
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
														<xsl:if test="string(boolean(string($var487_result))) != 'false'">
															<xsl:for-each select="$var486_KGOrganizationFeatures/ns1:KGOKPO">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:variable name="var489_" select="string(string-length(string($var488_val)))"/>
											<xsl:variable name="var490_resultof_equal" select="($var489_ = '13')"/>
											<csdo:BusinessEntityId>
												<xsl:if test="string(((string($var490_resultof_equal) != 'false') or (($var489_ = '15') or ($var489_ = '8')))) != 'false'">
													<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var490_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var489_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var489_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
												</xsl:if>
												<xsl:value-of select="string($var488_val)"/>
											</csdo:BusinessEntityId>
										</xsl:if>
										<xsl:for-each select="$var473_ForeignTradeConsignee/ns0:UITN">
											<casdo:CAUniqueCustomsNumberId>
												<xsl:for-each select="ns0:CountryCode">
													<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
												</xsl:for-each>
												<xsl:value-of select="string(ns0:UITNCode)"/>
											</casdo:CAUniqueCustomsNumberId>
										</xsl:for-each>
										<xsl:variable name="var513_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var478_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var492_result">
														<xsl:for-each select="$var474_RFOrganizationFeatures">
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
													<xsl:value-of select="boolean(string($var492_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var493_RKOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var494_result">
														<xsl:for-each select="$var493_RKOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var494_result))) != 'false'">
															<xsl:variable name="var495_result">
																<xsl:for-each select="$var493_RKOrganizationFeatures">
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
															<xsl:value-of select="boolean(string($var495_result))"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var496_RBOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var497_result">
																<xsl:for-each select="$var496_RBOrganizationFeatures">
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
																<xsl:when test="string(boolean(string($var497_result))) != 'false'">
																	<xsl:variable name="var498_result">
																		<xsl:for-each select="$var496_RBOrganizationFeatures">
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
																	<xsl:value-of select="boolean(string($var498_result))"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var499_RAOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var500_result">
																		<xsl:for-each select="$var499_RAOrganizationFeatures">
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
																		<xsl:when test="string(boolean(string($var500_result))) != 'false'">
																			<xsl:variable name="var501_result">
																				<xsl:for-each select="$var499_RAOrganizationFeatures">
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
																			<xsl:value-of select="boolean(string($var501_result))"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var502_KGOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var503_result">
																				<xsl:for-each select="$var502_KGOrganizationFeatures">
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
																				<xsl:when test="string(boolean(string($var503_result))) != 'false'">
																					<xsl:variable name="var504_result">
																						<xsl:for-each select="$var502_KGOrganizationFeatures">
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
																					<xsl:value-of select="boolean(string($var504_result))"/>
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
										<xsl:if test="string((string($var513_result) != 'false')) != 'false'">
											<csdo:TaxpayerId>
												<xsl:choose>
													<xsl:when test="string((string((string($var478_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:for-each select="$var474_RFOrganizationFeatures/ns1:INN">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var505_RKOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RKOrganizationFeatures"/>
														<xsl:variable name="var506_result">
															<xsl:for-each select="$var505_RKOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var506_result))) != 'false'">
																<xsl:for-each select="$var505_RKOrganizationFeatures/ns1:BIN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var507_RBOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RBOrganizationFeatures"/>
																<xsl:variable name="var508_result">
																	<xsl:for-each select="$var507_RBOrganizationFeatures">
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
																	<xsl:when test="string(boolean(string($var508_result))) != 'false'">
																		<xsl:for-each select="$var507_RBOrganizationFeatures/ns1:UNP">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var509_RAOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:RAOrganizationFeatures"/>
																		<xsl:variable name="var510_result">
																			<xsl:for-each select="$var509_RAOrganizationFeatures">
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
																			<xsl:when test="string(boolean(string($var510_result))) != 'false'">
																				<xsl:for-each select="$var509_RAOrganizationFeatures/ns1:UNN">
																					<xsl:value-of select="string(.)"/>
																				</xsl:for-each>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:variable name="var511_KGOrganizationFeatures" select="$var473_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
																				<xsl:variable name="var512_result">
																					<xsl:for-each select="$var511_KGOrganizationFeatures">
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
																				<xsl:if test="string(boolean(string($var512_result))) != 'false'">
																					<xsl:for-each select="$var511_KGOrganizationFeatures/ns1:KGINN">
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
										<xsl:variable name="var515_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var476_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var514_result">
														<xsl:for-each select="$var474_RFOrganizationFeatures">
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
													<xsl:value-of select="boolean(string($var514_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var515_result) != 'false')) != 'false'">
											<csdo:TaxRegistrationReasonCode>
												<xsl:if test="string((string((string($var476_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var474_RFOrganizationFeatures/ns1:KPP">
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
										<xsl:for-each select="$var472_DeliveryTerms/ns0:DeliveryTermsStringCode">
											<casdo:DeliveryTermsCode>
												<xsl:attribute name="codeListId">2014</xsl:attribute>
												<xsl:value-of select="string(.)"/>
											</casdo:DeliveryTermsCode>
										</xsl:for-each>
										<xsl:for-each select="$var472_DeliveryTerms/ns0:DeliveryPlace">
											<casdo:PlaceName>
												<xsl:value-of select="string(.)"/>
											</casdo:PlaceName>
										</xsl:for-each>
										<xsl:for-each select="$var472_DeliveryTerms/ns0:DeliveryTermsRBCode">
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
										<xsl:variable name="var516_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<cacdo:GoodsMeasureDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var516_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var516_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<xsl:if test="string((((string($var407_resultof_exists) != 'false') or (string($var405_resultof_exists) != 'false')) or (string($var408_resultof_exists) != 'false'))) != 'false'">
								<cacdo:OriginCountryDetails>
									<casdo:CACountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string((string($var407_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var399_OriginCountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'00'"/>
											</xsl:otherwise>
										</xsl:choose>
									</casdo:CACountryCode>
									<xsl:if test="string((string($var405_resultof_exists) != 'false')) != 'false'">
										<casdo:ShortCountryName>
											<xsl:if test="string((string($var405_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var402_OriginCountryName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</casdo:ShortCountryName>
									</xsl:if>
									<xsl:if test="string((string($var408_resultof_exists) != 'false')) != 'false'">
										<csdo:TerritoryCode>
											<xsl:if test="string((string($var408_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var398_RBOriginCountryCode">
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
							<xsl:for-each select="ns2:CustomsProcedure">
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
									<xsl:variable name="var517_result">
										<xsl:for-each select="$var97_KDToutCUMainContractTerms">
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
									<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean(string($var517_result))) != 'false'"><xsl:for-each select="$var97_KDToutCUMainContractTerms/ns0:ContractCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<xsl:for-each select="ns2:PreviousCustomsCost">
								<casdo:CustomsValuePreviousAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:CustomsValuePreviousAmount>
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
									<xsl:attribute name="currencyCode">USD</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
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
										<xsl:variable name="var518_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<cacdo:QuotaWriteOffMeasureDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var518_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var518_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<xsl:for-each select="ns2:KDToutPrecedingDocument">
								<xsl:variable name="var519_PrecedingDocumentOrdinalId" select="ns0:PrecedingDocumentOrdinalId"/>
								<xsl:variable name="var520_PrecedingDocumentCustomsCode" select="ns0:PrecedingDocumentCustomsCode"/>
								<xsl:variable name="var521_PrecedingDocumentDate" select="ns0:PrecedingDocumentDate"/>
								<xsl:variable name="var522_PrecedingDocumentNumber" select="ns0:PrecedingDocumentNumber"/>
								<xsl:variable name="var523_resultof_exists" select="boolean($var522_PrecedingDocumentNumber)"/>
								<xsl:variable name="var524_resultof_exists" select="boolean($var520_PrecedingDocumentCustomsCode)"/>
								<xsl:variable name="var525_resultof_exists" select="boolean($var521_PrecedingDocumentDate)"/>
								<xsl:variable name="var591_SupplementaryGoodsQuantity" select="ns0:SupplementaryGoodsQuantity"/>
								<xsl:variable name="var592_CustomsCost" select="ns0:CustomsCost"/>
								<xsl:variable name="var593_NetWeightQuantity" select="ns0:NetWeightQuantity"/>
								<xsl:variable name="var596_NetWeight" select="ns0:NetWeight"/>
								<xsl:variable name="var597_PrcDocGoodsTNVEDCode" select="ns0:PrcDocGoodsTNVEDCode"/>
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
									<xsl:if test="string(((((string($var524_resultof_exists) != 'false') or (string($var525_resultof_exists) != 'false')) or (string($var523_resultof_exists) != 'false')) or boolean($var519_PrecedingDocumentOrdinalId))) != 'false'">
										<cacdo:CustomsDocIdDetails>
											<csdo:CustomsOfficeCode>
												<xsl:choose>
													<xsl:when test="string((string($var524_resultof_exists) != 'false')) != 'false'">
														<xsl:for-each select="$var520_PrecedingDocumentCustomsCode">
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
													<xsl:when test="string((string($var525_resultof_exists) != 'false')) != 'false'">
														<xsl:for-each select="$var521_PrecedingDocumentDate">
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
													<xsl:when test="string((string($var523_resultof_exists) != 'false')) != 'false'">
														<xsl:for-each select="$var522_PrecedingDocumentNumber">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'000000'"/>
													</xsl:otherwise>
												</xsl:choose>
											</casdo:CustomsDocumentId>
											<xsl:for-each select="$var519_PrecedingDocumentOrdinalId">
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
							<xsl:for-each select="ns2:KDToutPresentedDocument">
								<xsl:variable name="var527_RFGPresentedDocId" select="ns0:RFG44PresentedDocId"/>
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
									<xsl:for-each select="$var527_RFGPresentedDocId/ns0:DocumentModeID">
										<casdo:EDocCode>
											<xsl:value-of select="substring(string(.), '1', '10')"/>
										</casdo:EDocCode>
									</xsl:for-each>
									<xsl:variable name="var528_result">
										<xsl:for-each select="$var527_RFGPresentedDocId">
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
									<xsl:variable name="var529_result">
										<xsl:for-each select="$var527_RFGPresentedDocId">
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
									<xsl:if test="string((boolean(string($var528_result)) or boolean(string($var529_result)))) != 'false'">
										<cacdo:DocArchIdDetails>
											<xsl:for-each select="$var527_RFGPresentedDocId/ns0:ElectronicArchID">
												<casdo:EArchId>
													<xsl:value-of select="string(.)"/>
												</casdo:EArchId>
											</xsl:for-each>
											<xsl:variable name="var530_result">
												<xsl:for-each select="$var527_RFGPresentedDocId">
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
													<xsl:when test="string(boolean(string($var530_result))) != 'false'">
														<xsl:for-each select="$var527_RFGPresentedDocId/ns0:ElectronicDocumentID">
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
							<xsl:for-each select="ns2:KDToutCustomsPaymentCalculation">
								<xsl:variable name="var534_cur" select="."/>
								<xsl:variable name="var531_Rate" select="ns0:Rate"/>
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
										<xsl:variable name="var532_result">
											<xsl:choose>
												<xsl:when test="string(boolean($var531_Rate)) != 'false'">
													<xsl:for-each select="$var531_Rate">
														<xsl:value-of select="string(number(string(.)))"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'0'"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<casdo:DutyTaxFeeRateValue>
											<xsl:value-of select="string(number($var532_result))"/>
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
										<xsl:variable name="var533_PaymentCurrencyCode" select="$var534_cur/ns0:PaymentCurrencyCode"/>
										<casdo:CAPaymentNAmount>
											<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var533_PaymentCurrencyCode)) != 'false'"><xsl:for-each select="$var533_PaymentCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
								<xsl:variable name="var535_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:GoodsControlMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var535_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var535_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<cacdo:GDCChangeDetails>
								<casdo:StageChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:PhaseChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:StageChangeCode>
								<casdo:ReasonChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:BasisCompilation)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:ReasonChangeCode>
								<casdo:QuantityChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:QuantityChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:QuantityChangeCode>
								<casdo:CountryChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:CountryChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:CountryChangeCode>
								<casdo:TNVEDChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:TNVEDChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:TNVEDChangeCode>
								<casdo:CustomsCostChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:CustCostChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:CustomsCostChangeCode>
								<casdo:CustomsPaymentChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:CustomsPaymentChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:CustomsPaymentChangeCode>
								<casdo:OtherChangeCode>
									<xsl:choose>
										<xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var5_ChangeCode">
												<xsl:value-of select="string(ns2:OtherChanges)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'a'"/>
										</xsl:otherwise>
									</xsl:choose>
								</casdo:OtherChangeCode>
							</cacdo:GDCChangeDetails>
						</cacdo:GDGoodsItemDetails>
					</xsl:for-each>
					<xsl:for-each select="$var93_KDToutCUPayments/ns2:KDToutCustomsPayment">
						<xsl:variable name="var36_cur" select="."/>
						<xsl:variable name="var5_PaymentCurrencyCode" select="ns0:PaymentCurrencyCode"/>
						<xsl:variable name="var6_resultof_exists" select="boolean($var5_PaymentCurrencyCode)"/>
						<cacdo:GDCFactPaymentDetails>
							<casdo:CustomsTaxModeCode>
								<xsl:attribute name="codeListId">2010</xsl:attribute>
								<xsl:value-of select="string(ns0:PaymentModeCode)"/>
							</casdo:CustomsTaxModeCode>
							<casdo:CAPaymentNAmount>
								<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'"><xsl:for-each select="$var5_PaymentCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'643'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
							<xsl:for-each select="ns2:PaymentPrevious">
								<xsl:variable name="var7_RateCurrencyCodePrevious" select="$var36_cur/ns2:RateCurrencyCodePrevious"/>
								<casdo:PreviousCAPaymentNAmount>
									<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var7_RateCurrencyCodePrevious)) != 'false'"><xsl:for-each select="$var7_RateCurrencyCodePrevious"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'643'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:PreviousCAPaymentNAmount>
							</xsl:for-each>
							<xsl:for-each select="ns2:ChangeAmount">
								<casdo:DifferenceCAPaymentNAmount>
									<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string((string($var6_resultof_exists) != 'false')) != 'false'"><xsl:for-each select="$var5_PaymentCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'643'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:DifferenceCAPaymentNAmount>
							</xsl:for-each>
							<xsl:for-each select="ns2:PaymentDocument">
								<xsl:variable name="var8_PaymentDocCurrencyCode" select="ns2:PaymentDocCurrencyCode"/>
								<xsl:variable name="var9_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
								<xsl:variable name="var10_result">
									<xsl:for-each select="$var9_RBOrganizationFeatures">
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
								<xsl:variable name="var11_resultof_any" select="boolean(string($var10_result))"/>
								<xsl:variable name="var12_result">
									<xsl:for-each select="$var9_RBOrganizationFeatures">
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
								<xsl:variable name="var13_resultof_any" select="boolean(string($var12_result))"/>
								<cacdo:GDCPaymentDocDetails>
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
									<xsl:variable name="var24_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var11_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var14_result">
													<xsl:for-each select="$var9_RBOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var14_result))) != 'false'">
														<xsl:value-of select="true()"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var15_result">
															<xsl:for-each select="ns2:RKOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var15_result))"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var16_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
												<xsl:variable name="var17_result">
													<xsl:for-each select="$var16_RKOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var17_result))) != 'false'">
														<xsl:variable name="var18_result">
															<xsl:for-each select="$var16_RKOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var18_result))) != 'false'">
																<xsl:value-of select="true()"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var19_result">
																	<xsl:for-each select="$var9_RBOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var19_result))"/>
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
									<xsl:if test="string((string($var24_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var11_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var20_result">
														<xsl:for-each select="$var9_RBOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var20_result))) != 'false'">
															<xsl:for-each select="$var9_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:for-each select="ns2:RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var21_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
													<xsl:variable name="var22_result">
														<xsl:for-each select="$var21_RKOrganizationFeatures">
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
													<xsl:if test="string(boolean(string($var22_result))) != 'false'">
														<xsl:variable name="var23_result">
															<xsl:for-each select="$var21_RKOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var23_result))) != 'false'">
																<xsl:for-each select="$var21_RKOrganizationFeatures/ns1:BIN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:for-each select="$var9_RBOrganizationFeatures/ns1:UNP">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:TaxpayerId>
									</xsl:if>
									<xsl:variable name="var35_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var13_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var25_result">
													<xsl:for-each select="$var9_RBOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var25_result))) != 'false'">
														<xsl:value-of select="true()"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var26_result">
															<xsl:for-each select="ns2:RKOrganizationFeatures">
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
														<xsl:value-of select="boolean(string($var26_result))"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var27_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
												<xsl:variable name="var28_result">
													<xsl:for-each select="$var27_RKOrganizationFeatures">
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
													<xsl:when test="string(boolean(string($var28_result))) != 'false'">
														<xsl:variable name="var29_result">
															<xsl:for-each select="$var27_RKOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var29_result))) != 'false'">
																<xsl:value-of select="true()"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var30_result">
																	<xsl:for-each select="$var9_RBOrganizationFeatures">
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
																<xsl:value-of select="boolean(string($var30_result))"/>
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
									<xsl:if test="string((string($var35_result) != 'false')) != 'false'">
										<casdo:PersonId>
											<xsl:choose>
												<xsl:when test="string((string((string($var13_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var31_result">
														<xsl:for-each select="$var9_RBOrganizationFeatures">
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
														<xsl:when test="string(boolean(string($var31_result))) != 'false'">
															<xsl:for-each select="$var9_RBOrganizationFeatures/ns1:RBIdentificationNumber">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:for-each select="ns2:RKOrganizationFeatures/ns1:IIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var32_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
													<xsl:variable name="var33_result">
														<xsl:for-each select="$var32_RKOrganizationFeatures">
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
													<xsl:if test="string(boolean(string($var33_result))) != 'false'">
														<xsl:variable name="var34_result">
															<xsl:for-each select="$var32_RKOrganizationFeatures">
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
															<xsl:when test="string(boolean(string($var34_result))) != 'false'">
																<xsl:for-each select="$var32_RKOrganizationFeatures/ns1:IIN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:for-each select="$var9_RBOrganizationFeatures/ns1:RBIdentificationNumber">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</casdo:PersonId>
									</xsl:if>
									<xsl:for-each select="ns2:UITN">
										<casdo:CAUniqueCustomsNumberId>
											<xsl:for-each select="ns4:CountryCode">
												<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
											</xsl:for-each>
											<xsl:value-of select="string(ns4:UITNCode)"/>
										</casdo:CAUniqueCustomsNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns2:IdentityCard">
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
									<xsl:for-each select="ns2:PaymentDate">
										<casdo:PaymentDate>
											<xsl:value-of select="string(.)"/>
										</casdo:PaymentDate>
									</xsl:for-each>
									<xsl:for-each select="ns2:PaymentWayCode">
										<casdo:CustomsTaxPaymentMethodCode>
											<xsl:attribute name="codeListId">2011</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</casdo:CustomsTaxPaymentMethodCode>
									</xsl:for-each>
									<casdo:CAPaymentNAmount>
										<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var8_PaymentDocCurrencyCode)) != 'false'"><xsl:for-each select="$var8_PaymentDocCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'643'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(ns2:DocPaymentAmount)))"/>
									</casdo:CAPaymentNAmount>
								</cacdo:GDCPaymentDocDetails>
							</xsl:for-each>
						</cacdo:GDCFactPaymentDetails>
					</xsl:for-each>
					<xsl:for-each select="$var93_KDToutCUPayments//ns2:CUDelayPayments">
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
					<xsl:for-each select="$var92_KDToutCUGoodsShipment/ns2:Guarantee">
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
				</cacdo:GDGoodsShipmentDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDToutGoodsShipment/ns2:KDToutCarrier">
				<xsl:variable name="var566_CommunicationDetails" select="ns4:CommunicationDetails"/>
				<xsl:variable name="var567_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
				<xsl:variable name="var568_result">
					<xsl:for-each select="$var567_RFOrganizationFeatures">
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
				<xsl:variable name="var569_resultof_any" select="boolean(string($var568_result))"/>
				<xsl:variable name="var570_result">
					<xsl:for-each select="$var567_RFOrganizationFeatures">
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
				<xsl:variable name="var571_resultof_any" select="boolean(string($var570_result))"/>
				<xsl:variable name="var572_result">
					<xsl:for-each select="$var567_RFOrganizationFeatures">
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
				<xsl:variable name="var573_resultof_any" select="boolean(string($var572_result))"/>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:CustomsRepresentative">
				<xsl:variable name="var619_RepresentativeContractDetails" select="ns3:RepresentativeContractDetails"/>
				<xsl:variable name="var620_BrokerRegistryDocDetails" select="ns3:BrokerRegistryDocDetails"/>
				<xsl:variable name="var621_RFOrganizationFeatures" select="$var619_RepresentativeContractDetails/ns3:RFOrganizationFeatures"/>
				<xsl:variable name="var622_RBOrganizationFeatures" select="$var619_RepresentativeContractDetails/ns3:RBOrganizationFeatures"/>
				<xsl:variable name="var623_DocArchIdDetails" select="$var619_RepresentativeContractDetails/ns3:DocArchIdDetails"/>
				<xsl:variable name="var624_RegisterDocumentDetails" select="$var620_BrokerRegistryDocDetails/ns3:RegisterDocumentDetails"/>
				<xsl:variable name="var625_result">
					<xsl:for-each select="$var621_RFOrganizationFeatures">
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
				<xsl:variable name="var626_resultof_any" select="boolean(string($var625_result))"/>
				<xsl:variable name="var627_result">
					<xsl:for-each select="$var622_RBOrganizationFeatures">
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
				<xsl:variable name="var628_resultof_any" select="boolean(string($var627_result))"/>
				<cacdo:SignatoryRepresentativeDetails>
					<cacdo:BrokerRegistryDocDetails>
						<xsl:for-each select="$var620_BrokerRegistryDocDetails/ns3:DocKindCode">
							<csdo:DocKindCode>
								<xsl:attribute name="codeListId">2009</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:DocKindCode>
						</xsl:for-each>
						<cacdo:RegisterDocumentIdDetails>
							<xsl:for-each select="$var620_BrokerRegistryDocDetails/ns3:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<casdo:RegistrationNumberId>
								<xsl:value-of select="substring(string($var620_BrokerRegistryDocDetails/ns3:RegistrationNumberId), '1', '25')"/>
							</casdo:RegistrationNumberId>
							<xsl:for-each select="$var620_BrokerRegistryDocDetails/ns3:ReregistrationCode">
								<casdo:ReregistrationCode>
									<xsl:value-of select="string(.)"/>
								</casdo:ReregistrationCode>
							</xsl:for-each>
							<xsl:for-each select="$var624_RegisterDocumentDetails/ns4:AEORegistryKindCode">
								<casdo:AEORegistryKindCode>
									<xsl:value-of select="string(.)"/>
								</casdo:AEORegistryKindCode>
							</xsl:for-each>
						</cacdo:RegisterDocumentIdDetails>
					</cacdo:BrokerRegistryDocDetails>
					<cacdo:RepresentativeContractDetails>
						<xsl:for-each select="$var619_RepresentativeContractDetails/ns4:DocKindCode">
							<csdo:DocKindCode>
								<xsl:attribute name="codeListId">2009</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var619_RepresentativeContractDetails/ns1:PrDocumentName">
							<csdo:DocName>
								<xsl:value-of select="string(.)"/>
							</csdo:DocName>
						</xsl:for-each>
						<xsl:for-each select="$var619_RepresentativeContractDetails/ns1:PrDocumentNumber">
							<csdo:DocId>
								<xsl:value-of select="string(.)"/>
							</csdo:DocId>
						</xsl:for-each>
						<xsl:for-each select="$var619_RepresentativeContractDetails/ns1:PrDocumentDate">
							<csdo:DocCreationDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocCreationDate>
						</xsl:for-each>
						<xsl:for-each select="$var619_RepresentativeContractDetails/ns4:DocStartDate">
							<csdo:DocStartDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocStartDate>
						</xsl:for-each>
						<xsl:for-each select="$var619_RepresentativeContractDetails/ns4:DocValidityDate">
							<csdo:DocValidityDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocValidityDate>
						</xsl:for-each>
					</cacdo:RepresentativeContractDetails>
				</cacdo:SignatoryRepresentativeDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:FilledPerson">
				<xsl:variable name="var643_SigningDetails" select="ns3:SigningDetails"/>
				<xsl:variable name="var644_CommunicationDetails" select="$var643_SigningDetails/ns4:CommunicationDetails"/>
				<cacdo:SignatoryPersonV2Details>
					<cacdo:SigningDetails>
						<ccdo:FullNameDetails>
							<csdo:FirstName>
								<xsl:value-of select="substring(string($var643_SigningDetails/ns1:PersonName), '1', '120')"/>
							</csdo:FirstName>
							<xsl:for-each select="$var643_SigningDetails/ns1:PersonMiddleName">
								<csdo:MiddleName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</csdo:MiddleName>
							</xsl:for-each>
							<csdo:LastName>
								<xsl:value-of select="substring(string($var643_SigningDetails/ns1:PersonSurname), '1', '120')"/>
							</csdo:LastName>
						</ccdo:FullNameDetails>
						<xsl:for-each select="$var643_SigningDetails/ns1:PersonPost">
							<csdo:PositionName>
								<xsl:value-of select="substring(string(.), '1', '120')"/>
							</csdo:PositionName>
						</xsl:for-each>
						<xsl:for-each select="$var644_CommunicationDetails/ns1:Phone">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var644_CommunicationDetails/ns1:Fax">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var644_CommunicationDetails/ns1:Telex">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var644_CommunicationDetails/ns1:E_mail">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<casdo:SigningDate>
							<xsl:value-of select="substring(string(string($var643_SigningDetails/ns4:SigningDate)), '1', '10')"/>
						</casdo:SigningDate>
					</cacdo:SigningDetails>
					<xsl:for-each select="ns3:SignatoryPersonIdentityDetails">
						<xsl:variable name="var645_CountryCode" select="ns4:CountryCode"/>
						<xsl:variable name="var646_IdentityCardName" select="ns4:IdentityCardName"/>
						<xsl:variable name="var647_DocArchIdDetails" select="ns3:DocArchIdDetails"/>
						<xsl:variable name="var648_resultof_exists" select="boolean($var646_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string(boolean($var645_CountryCode)) != 'false'">
										<xsl:for-each select="$var645_CountryCode">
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
							<xsl:if test="string(((string($var648_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var648_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var646_IdentityCardName">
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
			<xsl:for-each select="$var1_KDToutCU/ns2:KDTFilledInfo/ns2:CustomsRepresentative">
				<xsl:variable name="var619.1_RepresentativeContractDetails" select="ns3:RepresentativeContractDetails"/>
				<xsl:variable name="var620.1_BrokerRegistryDocDetails" select="ns3:BrokerRegistryDocDetails"/>
				<xsl:variable name="var624.1_RegisterDocumentDetails" select="$var620.1_BrokerRegistryDocDetails/ns3:RegisterDocumentDetails"/>
				<cacdo:GDCSignatoryRepresentativeDetails>
					<cacdo:RegisterDocumentIdDetails>
						<xsl:for-each select="$var620.1_BrokerRegistryDocDetails/ns3:DocKindCode">
							<csdo:DocKindCode>
								<xsl:attribute name="codeListId">2009</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var624.1_RegisterDocumentDetails/ns4:CountryA2Code">
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:UnifiedCountryCode>
						</xsl:for-each>
						<casdo:RegistrationNumberId>
							<xsl:value-of select="substring(string($var624.1_RegisterDocumentDetails/ns4:RegistrationNumberId), '1', '25')"/>
						</casdo:RegistrationNumberId>
						<xsl:for-each select="$var624.1_RegisterDocumentDetails/ns4:ReregistrationCode">
							<casdo:ReregistrationCode>
								<xsl:value-of select="string(.)"/>
							</casdo:ReregistrationCode>
						</xsl:for-each>
						<xsl:for-each select="$var624.1_RegisterDocumentDetails/ns4:AEORegistryKindCode">
							<casdo:AEORegistryKindCode>
								<xsl:value-of select="string(.)"/>
							</casdo:AEORegistryKindCode>
						</xsl:for-each>
					</cacdo:RegisterDocumentIdDetails>
					<cacdo:RepresentativeContractDetails>
						<xsl:for-each select="$var619.1_RepresentativeContractDetails/ns4:DocKindCode">
							<csdo:DocKindCode>
								<xsl:attribute name="codeListId">2009</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var619.1_RepresentativeContractDetails/ns1:PrDocumentName">
							<csdo:DocName>
								<xsl:value-of select="string(.)"/>
							</csdo:DocName>
						</xsl:for-each>
						<xsl:for-each select="$var619.1_RepresentativeContractDetails/ns1:PrDocumentNumber">
							<csdo:DocId>
								<xsl:value-of select="string(.)"/>
							</csdo:DocId>
						</xsl:for-each>
						<xsl:for-each select="$var619.1_RepresentativeContractDetails/ns1:PrDocumentDate">
							<csdo:DocCreationDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocCreationDate>
						</xsl:for-each>
						<xsl:for-each select="$var619.1_RepresentativeContractDetails/ns4:DocStartDate">
							<csdo:DocStartDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocStartDate>
						</xsl:for-each>
						<xsl:for-each select="$var619.1_RepresentativeContractDetails/ns4:DocValidityDate">
							<csdo:DocValidityDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocValidityDate>
						</xsl:for-each>
					</cacdo:RepresentativeContractDetails>
				</cacdo:GDCSignatoryRepresentativeDetails>
			</xsl:for-each>
			<xsl:if test="$var1_KDToutCU/ns2:KDTFilledInfo">
				<cacdo:GDCSignatoryPersonDetails>
					<xsl:for-each select="$var1_KDToutCU/ns2:KDTFilledInfo">
						<xsl:variable name="var643.1_SigningDetails" select="ns2:FilledPerson/ns3:SigningDetails"/>
						<xsl:variable name="var644.1_CommunicationDetails" select="$var643.1_SigningDetails/ns4:CommunicationDetails"/>
						<cacdo:SigningDetails>
							<ccdo:FullNameDetails>
								<csdo:FirstName>
									<xsl:value-of select="substring(string($var643.1_SigningDetails/ns1:PersonName), '1', '120')"/>
								</csdo:FirstName>
								<xsl:for-each select="$var643.1_SigningDetails/ns1:PersonMiddleName">
									<csdo:MiddleName>
										<xsl:value-of select="substring(string(.), '1', '120')"/>
									</csdo:MiddleName>
								</xsl:for-each>
								<csdo:LastName>
									<xsl:value-of select="substring(string($var643.1_SigningDetails/ns1:PersonSurname), '1', '120')"/>
								</csdo:LastName>
							</ccdo:FullNameDetails>
							<xsl:for-each select="$var643.1_SigningDetails/ns1:PersonPost">
								<csdo:PositionName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</csdo:PositionName>
							</xsl:for-each>
							<xsl:for-each select="$var644.1_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var644.1_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var644.1_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var644.1_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<casdo:SigningDate>
								<xsl:value-of select="substring(string(string($var643.1_SigningDetails/ns4:SigningDate)), '1', '10')"/>
							</casdo:SigningDate>
						</cacdo:SigningDetails>
					</xsl:for-each>
					<xsl:for-each select="$var1_KDToutCU/ns2:KDTFilledInfo/ns2:FilledPerson/ns3:SignatoryPersonIdentityDetails">
						<xsl:variable name="var645.1_CountryCode" select="ns4:CountryCode"/>
						<xsl:variable name="var646.1_IdentityCardName" select="ns4:IdentityCardName"/>
						<xsl:variable name="var648.1_resultof_exists" select="boolean($var646.1_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string(boolean($var645.1_CountryCode)) != 'false'">
										<xsl:for-each select="$var645.1_CountryCode">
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
							<xsl:if test="string(((string($var648.1_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var648.1_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var646.1_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var649.1_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var649.1_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var649.1_FullIdentityCardName">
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
					<xsl:for-each select="$var1_KDToutCU/ns2:KDTFilledInfo/ns2:FilledPerson/ns3:QualificationCertificate">
						<casdo:QualificationCertificateId>
							<xsl:value-of select="string(.)"/>
						</casdo:QualificationCertificateId>
					</xsl:for-each>
					<xsl:for-each select="$var1_KDToutCU/ns2:KDTFilledInfo/ns2:FilledPerson/ns3:PowerOfAttorneyDetails">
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
							<xsl:for-each select="ns3:EDocCode">
								<casdo:EDocCode>
									<xsl:value-of select="string(.)"/>
								</casdo:EDocCode>
							</xsl:for-each>
						</cacdo:PowerOfAttorneyDetails>
					</xsl:for-each>
				</cacdo:GDCSignatoryPersonDetails>
			</xsl:if>
			<xsl:for-each select="$var1_KDToutCU/ns2:RegNumberDoc">
				<casdo:InternalDocId>
					<xsl:value-of select="string(.)"/>
				</casdo:InternalDocId>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:SecurityLabelCode">
				<casdo:SecurityLabelId>
					<xsl:value-of select="string(.)"/>
				</casdo:SecurityLabelId>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:KDTFilledInfo/ns2:SecurityLabelCode">
				<casdo:GDCSecurityLabelId>
					<xsl:value-of select="string(.)"/>
				</casdo:GDCSecurityLabelId>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:SubsoilSign">
				<casdo:SubsoilUserCode>
					<xsl:value-of select="string(.)"/>
				</casdo:SubsoilUserCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_KDToutCU/ns2:ChangeCode">
				<cacdo:GDCChangeDetails>
					<casdo:StageChangeCode>
						<xsl:value-of select="string(ns2:PhaseChanges)"/>
					</casdo:StageChangeCode>
					<casdo:ReasonChangeCode>
						<xsl:value-of select="string(ns2:BasisCompilation)"/>
					</casdo:ReasonChangeCode>
					<casdo:QuantityChangeCode>
						<xsl:value-of select="string(ns2:QuantityChanges)"/>
					</casdo:QuantityChangeCode>
					<casdo:CountryChangeCode>
						<xsl:value-of select="string(ns2:CountryChanges)"/>
					</casdo:CountryChangeCode>
					<casdo:TNVEDChangeCode>
						<xsl:value-of select="string(ns2:TNVEDChanges)"/>
					</casdo:TNVEDChangeCode>
					<casdo:CustomsCostChangeCode>
						<xsl:value-of select="string(ns2:CustCostChanges)"/>
					</casdo:CustomsCostChangeCode>
					<casdo:CustomsPaymentChangeCode>
						<xsl:value-of select="string(ns2:CustomsPaymentChanges)"/>
					</casdo:CustomsPaymentChangeCode>
					<casdo:OtherChangeCode>
						<xsl:value-of select="string(ns2:OtherChanges)"/>
					</casdo:OtherChangeCode>
				</cacdo:GDCChangeDetails>
			</xsl:for-each>
			<xsl:variable name="var657_result">
				<xsl:for-each select="$var1_KDToutCU">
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
			<xsl:variable name="var658_result">
				<xsl:for-each select="$var1_KDToutCU">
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
		</gdgdc:GoodsDeclaration>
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
