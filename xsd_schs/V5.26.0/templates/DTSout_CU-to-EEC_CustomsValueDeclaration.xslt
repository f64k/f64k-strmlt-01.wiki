<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
	xmlns:ns1="urn:customs.ru:CUESADDTSCommonAggregateTypes:5.24.0" 
	xmlns:ns2="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:ns3="urn:customs.ru:Information:CustomsDocuments:DTSout_CU:5.24.0" 
	xmlns:ns4="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
	xmlns:ns5="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
	exclude-result-prefixes="xs ns0 ns1 ns2 ns3 ns4 ns5">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_DTSoutCU" select="ns3:DTSout_CU"/>
		<cvd:CustomsValueDeclaration xmlns:csdo="urn:EEC:M:SimpleDataObjects:v0.4.14" xmlns:ccdo="urn:EEC:M:ComplexDataObjects:v0.4.14" xmlns:casdo="urn:EEC:M:CA:SimpleDataObjects:v1.8.1" xmlns:cacdo="urn:EEC:M:CA:ComplexDataObjects:v1.8.1" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:cvd="urn:EEC:R:038:CustomsValueDeclaration:v1.5.0">
			<xsl:for-each select="$var1_DTSoutCU/ns3:EECEDocHeaderAddInfo">
				<csdo:EDocCode>
					<xsl:value-of select="string(ns5:EDocCode)"/>
				</csdo:EDocCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<csdo:EDocId>
					<xsl:value-of select="string(ns2:DocumentID)"/>
				</csdo:EDocId>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns2:RefDocumentID">
				<csdo:EDocRefId>
					<xsl:value-of select="string(.)"/>
				</csdo:EDocRefId>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns3:EECEDocHeaderAddInfo">
				<csdo:EDocDateTime>
					<xsl:value-of select="string(ns5:EDocDateTime)"/>
				</csdo:EDocDateTime>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns3:GTDNumber">
				<cacdo:CustomsDeclarationIdDetails>
					<csdo:CustomsOfficeCode>
						<xsl:value-of select="string(ns2:CustomsCode)"/>
					</csdo:CustomsOfficeCode>
					<csdo:DocCreationDate>
						<xsl:value-of select="string(ns2:RegistrationDate)"/>
					</csdo:DocCreationDate>
					<casdo:CustomsDocumentId>
						<xsl:value-of select="string(ns2:GTDNumber)"/>
					</casdo:CustomsDocumentId>
				</cacdo:CustomsDeclarationIdDetails>
			</xsl:for-each>
			<xsl:variable name="var2_result">
				<xsl:for-each select="$var1_DTSoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns3:ElectronicDocumentSign)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<casdo:EDocIndicatorCode>
				<xsl:choose>
					<xsl:when test="string(boolean(string($var2_result))) != 'false'">
						<xsl:for-each select="$var1_DTSoutCU/ns3:ElectronicDocumentSign">
							<xsl:value-of select="string(.)"/>
						</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'ЭД'"/>
					</xsl:otherwise>
				</xsl:choose>
			</casdo:EDocIndicatorCode>
			<xsl:for-each select="$var1_DTSoutCU/ns3:GTDDocumentID">
				<casdo:ReferenceDocumentId>
					<xsl:value-of select="string(.)"/>
				</casdo:ReferenceDocumentId>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<casdo:CVDFormCode>
					<xsl:value-of select="string(number(string(ns3:FormDTS)))"/>
				</casdo:CVDFormCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<casdo:ValuationMethodCode>
					<xsl:attribute name="codeListId">2005</xsl:attribute>
					<xsl:value-of select="string(ns3:CustomsCostMethodCode)"/>
				</casdo:ValuationMethodCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns3:BaseMethodCode">
				<casdo:BaseValuationMethodCode>
					<xsl:attribute name="codeListId">2005</xsl:attribute>
					<xsl:value-of select="string(.)"/>
				</casdo:BaseValuationMethodCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns3:AdditionalSheetNumber">
				<casdo:AddPageQuantity>
					<xsl:value-of select="string(.)"/>
				</casdo:AddPageQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<xsl:variable name="var3_DTSoutSeller" select="ns3:DTSoutSeller"/>
				<xsl:variable name="var4_CommunicationDetails" select="$var3_DTSoutSeller/ns5:CommunicationDetails"/>
				<xsl:variable name="var5_RFOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RFOrganizationFeatures"/>
				<xsl:variable name="var6_result">
					<xsl:for-each select="$var5_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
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
					<xsl:for-each select="$var5_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var9_resultof_any" select="boolean(string($var8_result))"/>
				<xsl:variable name="var10_result">
					<xsl:for-each select="$var5_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:INN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var11_resultof_any" select="boolean(string($var10_result))"/>
				<cacdo:SellerDetails>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:CountryA2Code">
						<csdo:UnifiedCountryCode>
							<xsl:attribute name="codeListId">2021</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</csdo:UnifiedCountryCode>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns2:OrganizationName">
						<csdo:SubjectName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectName>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns2:ShortName">
						<csdo:SubjectBriefName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectBriefName>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:BusinessEntityTypeCode">
						<xsl:variable name="var12_CodeListId" select="ns5:CodeListId"/>
						<csdo:BusinessEntityTypeCode>
							<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var12_CodeListId)) != 'false'"><xsl:for-each select="$var12_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:value-of select="string(ns5:UnifiedCode)"/>
						</csdo:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:BusinessEntityTypeName">
						<csdo:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</csdo:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:variable name="var22_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var7_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var13_result">
									<xsl:for-each select="$var5_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var13_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var14_KGOrganizationFeatures" select="$var3_DTSoutSeller/ns2:KGOrganizationFeatures"/>
								<xsl:variable name="var15_result">
									<xsl:for-each select="$var14_KGOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var15_result))) != 'false'">
										<xsl:variable name="var16_result">
											<xsl:for-each select="$var14_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var16_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var22_result) != 'false')) != 'false'">
						<xsl:variable name="var19_val">
							<xsl:choose>
								<xsl:when test="string((string((string($var7_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var5_RFOrganizationFeatures/ns2:OGRN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var17_KGOrganizationFeatures" select="$var3_DTSoutSeller/ns2:KGOrganizationFeatures"/>
									<xsl:variable name="var18_result">
										<xsl:for-each select="$var17_KGOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string(boolean(string($var18_result))) != 'false'">
										<xsl:for-each select="$var17_KGOrganizationFeatures/ns2:KGOKPO">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<xsl:variable name="var20_" select="string(string-length(string($var19_val)))"/>
						<xsl:variable name="var21_resultof_equal" select="($var20_ = '13')"/>
						<csdo:BusinessEntityId>
							<xsl:if test="string(((string($var21_resultof_equal) != 'false') or (($var20_ = '15') or ($var20_ = '8')))) != 'false'">
								<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var21_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var20_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var20_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
							</xsl:if>
							<xsl:value-of select="string($var19_val)"/>
						</csdo:BusinessEntityId>
					</xsl:if>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:UITN">
						<casdo:CAUniqueCustomsNumberId>
							<xsl:for-each select="ns5:CountryCode">
								<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
							</xsl:for-each>
							<xsl:value-of select="string(ns5:UITNCode)"/>
						</casdo:CAUniqueCustomsNumberId>
					</xsl:for-each>
					<xsl:variable name="var44_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var11_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var23_result">
									<xsl:for-each select="$var5_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var23_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var24_RKOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RKOrganizationFeatures"/>
								<xsl:variable name="var25_result">
									<xsl:for-each select="$var24_RKOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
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
										<xsl:variable name="var26_result">
											<xsl:for-each select="$var24_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:BIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var26_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var27_RBOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RBOrganizationFeatures"/>
										<xsl:variable name="var28_result">
											<xsl:for-each select="$var27_RBOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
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
													<xsl:for-each select="$var27_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var29_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var30_RAOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RAOrganizationFeatures"/>
												<xsl:variable name="var31_result">
													<xsl:for-each select="$var30_RAOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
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
														<xsl:variable name="var32_result">
															<xsl:for-each select="$var30_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var32_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var33_KGOrganizationFeatures" select="$var3_DTSoutSeller/ns2:KGOrganizationFeatures"/>
														<xsl:variable name="var34_result">
															<xsl:for-each select="$var33_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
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
																<xsl:variable name="var35_result">
																	<xsl:for-each select="$var33_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var35_result))"/>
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
					<xsl:if test="string((string($var44_result) != 'false')) != 'false'">
						<csdo:TaxpayerId>
							<xsl:choose>
								<xsl:when test="string((string((string($var11_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var5_RFOrganizationFeatures/ns2:INN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var36_RKOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RKOrganizationFeatures"/>
									<xsl:variable name="var37_result">
										<xsl:for-each select="$var36_RKOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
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
											<xsl:for-each select="$var36_RKOrganizationFeatures/ns2:BIN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var38_RBOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RBOrganizationFeatures"/>
											<xsl:variable name="var39_result">
												<xsl:for-each select="$var38_RBOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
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
													<xsl:for-each select="$var38_RBOrganizationFeatures/ns2:UNP">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var40_RAOrganizationFeatures" select="$var3_DTSoutSeller/ns2:RAOrganizationFeatures"/>
													<xsl:variable name="var41_result">
														<xsl:for-each select="$var40_RAOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var41_result))) != 'false'">
															<xsl:for-each select="$var40_RAOrganizationFeatures/ns2:UNN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var42_KGOrganizationFeatures" select="$var3_DTSoutSeller/ns2:KGOrganizationFeatures"/>
															<xsl:variable name="var43_result">
																<xsl:for-each select="$var42_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:if test="string(boolean(string($var43_result))) != 'false'">
																<xsl:for-each select="$var42_KGOrganizationFeatures/ns2:KGINN">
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
					<xsl:variable name="var46_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var9_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var45_result">
									<xsl:for-each select="$var5_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var45_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="false()"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var46_result) != 'false')) != 'false'">
						<csdo:TaxRegistrationReasonCode>
							<xsl:if test="string((string((string($var9_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:for-each select="$var5_RFOrganizationFeatures/ns2:KPP">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</csdo:TaxRegistrationReasonCode>
					</xsl:if>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:PersonId">
						<casdo:PersonId>
							<xsl:value-of select="string(.)"/>
						</casdo:PersonId>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:IdentityCard">
						<xsl:variable name="var47_IdentityCardName" select="ns5:IdentityCardName"/>
						<xsl:variable name="var48_resultof_exists" select="boolean($var47_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardCode">
								<csdo:IdentityDocKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var48_resultof_exists) != 'false') or boolean(ns5:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var48_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var47_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var49_FullIdentityCardName" select="ns5:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var49_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var49_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns5:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns5:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:SubjectAddressDetails">
						<ccdo:SubjectAddressDetails>
							<xsl:for-each select="ns5:AddressKindCode">
								<csdo:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:TerritoryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:Region">
								<csdo:RegionName>
									<xsl:value-of select="string(.)"/>
								</csdo:RegionName>
							</xsl:for-each>
							<xsl:for-each select="ns5:District">
								<csdo:DistrictName>
									<xsl:value-of select="string(.)"/>
								</csdo:DistrictName>
							</xsl:for-each>
							<xsl:for-each select="ns5:Town">
								<csdo:CityName>
									<xsl:value-of select="string(.)"/>
								</csdo:CityName>
							</xsl:for-each>
							<xsl:for-each select="ns5:City">
								<csdo:SettlementName>
									<xsl:value-of select="string(.)"/>
								</csdo:SettlementName>
							</xsl:for-each>
							<xsl:for-each select="ns5:StreetHouse">
								<csdo:StreetName>
									<xsl:value-of select="string(.)"/>
								</csdo:StreetName>
							</xsl:for-each>
							<xsl:for-each select="ns5:House">
								<csdo:BuildingNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:BuildingNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns5:Room">
								<csdo:RoomNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:RoomNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns5:PostalCode">
								<csdo:PostCode>
									<xsl:value-of select="string(.)"/>
								</csdo:PostCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:PostOfficeBoxId">
								<csdo:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</csdo:PostOfficeBoxId>
							</xsl:for-each>
						</ccdo:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="$var4_CommunicationDetails/ns2:Phone">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var4_CommunicationDetails/ns2:Fax">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var4_CommunicationDetails/ns2:Telex">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var4_CommunicationDetails/ns2:E_mail">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns5:SubjectBranch">
						<xsl:variable name="var144_CommunicationDetails" select="ns5:CommunicationDetails"/>
						<xsl:variable name="var145_RFOrganizationFeatures" select="ns2:RFOrganizationFeatures"/>
						<xsl:variable name="var146_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var147_resultof_any" select="boolean(string($var146_result))"/>
						<xsl:variable name="var148_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var149_resultof_any" select="boolean(string($var148_result))"/>
						<xsl:variable name="var150_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var151_resultof_any" select="boolean(string($var150_result))"/>
						<cacdo:SubjectBranchDetails>
							<xsl:for-each select="ns5:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns2:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns5:BusinessEntityTypeCode">
								<xsl:variable name="var152_CodeListId" select="ns5:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var152_CodeListId)) != 'false'"><xsl:for-each select="$var152_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns5:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var162_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var149_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var153_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var153_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var154_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
										<xsl:variable name="var155_result">
											<xsl:for-each select="$var154_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var155_result))) != 'false'">
												<xsl:variable name="var156_result">
													<xsl:for-each select="$var154_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var156_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var162_result) != 'false')) != 'false'">
								<xsl:variable name="var159_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var149_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var157_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
											<xsl:variable name="var158_result">
												<xsl:for-each select="$var157_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var158_result))) != 'false'">
												<xsl:for-each select="$var157_KGOrganizationFeatures/ns2:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var160_" select="string(string-length(string($var159_val)))"/>
								<xsl:variable name="var161_resultof_equal" select="($var160_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var161_resultof_equal) != 'false') or (($var160_ = '15') or ($var160_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var161_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var160_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var160_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var159_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns5:UITN">
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="ns5:CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:value-of select="string(ns5:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var184_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var147_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var163_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var163_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var164_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
										<xsl:variable name="var165_result">
											<xsl:for-each select="$var164_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var165_result))) != 'false'">
												<xsl:variable name="var166_result">
													<xsl:for-each select="$var164_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var166_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var167_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
												<xsl:variable name="var168_result">
													<xsl:for-each select="$var167_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var168_result))) != 'false'">
														<xsl:variable name="var169_result">
															<xsl:for-each select="$var167_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var169_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var170_RAOrganizationFeatures" select="ns2:RAOrganizationFeatures"/>
														<xsl:variable name="var171_result">
															<xsl:for-each select="$var170_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var171_result))) != 'false'">
																<xsl:variable name="var172_result">
																	<xsl:for-each select="$var170_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var172_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var173_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
																<xsl:variable name="var174_result">
																	<xsl:for-each select="$var173_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var174_result))) != 'false'">
																		<xsl:variable name="var175_result">
																			<xsl:for-each select="$var173_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var175_result))"/>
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
							<xsl:if test="string((string($var184_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var147_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var176_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
											<xsl:variable name="var177_result">
												<xsl:for-each select="$var176_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var177_result))) != 'false'">
													<xsl:for-each select="$var176_RKOrganizationFeatures/ns2:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var178_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
													<xsl:variable name="var179_result">
														<xsl:for-each select="$var178_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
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
															<xsl:for-each select="$var178_RBOrganizationFeatures/ns2:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var180_RAOrganizationFeatures" select="ns2:RAOrganizationFeatures"/>
															<xsl:variable name="var181_result">
																<xsl:for-each select="$var180_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var181_result))) != 'false'">
																	<xsl:for-each select="$var180_RAOrganizationFeatures/ns2:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var182_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
																	<xsl:variable name="var183_result">
																		<xsl:for-each select="$var182_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var183_result))) != 'false'">
																		<xsl:for-each select="$var182_KGOrganizationFeatures/ns2:KGINN">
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
							<xsl:variable name="var186_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var151_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var185_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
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
							</xsl:variable>
							<xsl:if test="string((string($var186_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var151_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns5:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns5:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns5:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns5:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns5:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns5:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns5:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns5:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns5:PostalCode">
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:E_mail">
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
					<xsl:for-each select="$var3_DTSoutSeller/ns4:EqualIndicator">
						<xsl:variable name="var217_resultof_cast" select="string(.)"/>
						<casdo:EqualIndicator>
							<xsl:value-of select="string(((normalize-space($var217_resultof_cast) = 'true') or (normalize-space($var217_resultof_cast) = '1')))"/>
						</casdo:EqualIndicator>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns4:ExchangePostOfficeCode">
						<casdo:ExchangePostOfficeCode>
							<xsl:value-of select="string(.)"/>
						</casdo:ExchangePostOfficeCode>
					</xsl:for-each>
					<xsl:for-each select="$var3_DTSoutSeller/ns4:SubjectAdditionalCode">
						<casdo:SubjectAdditionalCode>
							<xsl:value-of select="string(.)"/>
						</casdo:SubjectAdditionalCode>
					</xsl:for-each>
				</cacdo:SellerDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<xsl:variable name="var50_DTSoutBuyer" select="ns3:DTSoutBuyer"/>
				<xsl:variable name="var51_RFOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RFOrganizationFeatures"/>
				<xsl:variable name="var52_CommunicationDetails" select="$var50_DTSoutBuyer/ns5:CommunicationDetails"/>
				<xsl:variable name="var53_result">
					<xsl:for-each select="$var51_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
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
					<xsl:for-each select="$var51_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var56_resultof_any" select="boolean(string($var55_result))"/>
				<xsl:variable name="var57_result">
					<xsl:for-each select="$var51_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:INN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var58_resultof_any" select="boolean(string($var57_result))"/>
				<cacdo:BuyerDetails>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:CountryA2Code">
						<csdo:UnifiedCountryCode>
							<xsl:attribute name="codeListId">2021</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</csdo:UnifiedCountryCode>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns2:OrganizationName">
						<csdo:SubjectName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectName>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns2:ShortName">
						<csdo:SubjectBriefName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectBriefName>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:BusinessEntityTypeCode">
						<xsl:variable name="var59_CodeListId" select="ns5:CodeListId"/>
						<csdo:BusinessEntityTypeCode>
							<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var59_CodeListId)) != 'false'"><xsl:for-each select="$var59_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:value-of select="string(ns5:UnifiedCode)"/>
						</csdo:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:BusinessEntityTypeName">
						<csdo:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</csdo:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:variable name="var69_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var54_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var60_result">
									<xsl:for-each select="$var51_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var60_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var61_KGOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:KGOrganizationFeatures"/>
								<xsl:variable name="var62_result">
									<xsl:for-each select="$var61_KGOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var62_result))) != 'false'">
										<xsl:variable name="var63_result">
											<xsl:for-each select="$var61_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var63_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var69_result) != 'false')) != 'false'">
						<xsl:variable name="var66_val">
							<xsl:choose>
								<xsl:when test="string((string((string($var54_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var51_RFOrganizationFeatures/ns2:OGRN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var64_KGOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:KGOrganizationFeatures"/>
									<xsl:variable name="var65_result">
										<xsl:for-each select="$var64_KGOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string(boolean(string($var65_result))) != 'false'">
										<xsl:for-each select="$var64_KGOrganizationFeatures/ns2:KGOKPO">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<xsl:variable name="var67_" select="string(string-length(string($var66_val)))"/>
						<xsl:variable name="var68_resultof_equal" select="($var67_ = '13')"/>
						<csdo:BusinessEntityId>
							<xsl:if test="string(((string($var68_resultof_equal) != 'false') or (($var67_ = '15') or ($var67_ = '8')))) != 'false'">
								<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var68_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var67_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var67_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
							</xsl:if>
							<xsl:value-of select="string($var66_val)"/>
						</csdo:BusinessEntityId>
					</xsl:if>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:UITN">
						<casdo:CAUniqueCustomsNumberId>
							<xsl:for-each select="ns5:CountryCode">
								<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
							</xsl:for-each>
							<xsl:value-of select="string(ns5:UITNCode)"/>
						</casdo:CAUniqueCustomsNumberId>
					</xsl:for-each>
					<xsl:variable name="var91_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var58_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var70_result">
									<xsl:for-each select="$var51_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var70_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var71_RKOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RKOrganizationFeatures"/>
								<xsl:variable name="var72_result">
									<xsl:for-each select="$var71_RKOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var72_result))) != 'false'">
										<xsl:variable name="var73_result">
											<xsl:for-each select="$var71_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:BIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var73_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var74_RBOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RBOrganizationFeatures"/>
										<xsl:variable name="var75_result">
											<xsl:for-each select="$var74_RBOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var75_result))) != 'false'">
												<xsl:variable name="var76_result">
													<xsl:for-each select="$var74_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var76_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var77_RAOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RAOrganizationFeatures"/>
												<xsl:variable name="var78_result">
													<xsl:for-each select="$var77_RAOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var78_result))) != 'false'">
														<xsl:variable name="var79_result">
															<xsl:for-each select="$var77_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var79_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var80_KGOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:KGOrganizationFeatures"/>
														<xsl:variable name="var81_result">
															<xsl:for-each select="$var80_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var81_result))) != 'false'">
																<xsl:variable name="var82_result">
																	<xsl:for-each select="$var80_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var82_result))"/>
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
					<xsl:if test="string((string($var91_result) != 'false')) != 'false'">
						<csdo:TaxpayerId>
							<xsl:choose>
								<xsl:when test="string((string((string($var58_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var51_RFOrganizationFeatures/ns2:INN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var83_RKOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RKOrganizationFeatures"/>
									<xsl:variable name="var84_result">
										<xsl:for-each select="$var83_RKOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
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
											<xsl:for-each select="$var83_RKOrganizationFeatures/ns2:BIN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var85_RBOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RBOrganizationFeatures"/>
											<xsl:variable name="var86_result">
												<xsl:for-each select="$var85_RBOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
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
													<xsl:for-each select="$var85_RBOrganizationFeatures/ns2:UNP">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var87_RAOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:RAOrganizationFeatures"/>
													<xsl:variable name="var88_result">
														<xsl:for-each select="$var87_RAOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var88_result))) != 'false'">
															<xsl:for-each select="$var87_RAOrganizationFeatures/ns2:UNN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var89_KGOrganizationFeatures" select="$var50_DTSoutBuyer/ns2:KGOrganizationFeatures"/>
															<xsl:variable name="var90_result">
																<xsl:for-each select="$var89_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:if test="string(boolean(string($var90_result))) != 'false'">
																<xsl:for-each select="$var89_KGOrganizationFeatures/ns2:KGINN">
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
					<xsl:variable name="var93_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var56_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var92_result">
									<xsl:for-each select="$var51_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var92_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="false()"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var93_result) != 'false')) != 'false'">
						<csdo:TaxRegistrationReasonCode>
							<xsl:if test="string((string((string($var56_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:for-each select="$var51_RFOrganizationFeatures/ns2:KPP">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</csdo:TaxRegistrationReasonCode>
					</xsl:if>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:PersonId">
						<casdo:PersonId>
							<xsl:value-of select="string(.)"/>
						</casdo:PersonId>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:IdentityCard">
						<xsl:variable name="var94_IdentityCardName" select="ns5:IdentityCardName"/>
						<xsl:variable name="var95_resultof_exists" select="boolean($var94_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardCode">
								<csdo:IdentityDocKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var95_resultof_exists) != 'false') or boolean(ns5:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var95_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var94_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var96_FullIdentityCardName" select="ns5:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var96_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var96_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns5:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns5:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:SubjectAddressDetails">
						<ccdo:SubjectAddressDetails>
							<xsl:for-each select="ns5:AddressKindCode">
								<csdo:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:TerritoryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:Region">
								<csdo:RegionName>
									<xsl:value-of select="string(.)"/>
								</csdo:RegionName>
							</xsl:for-each>
							<xsl:for-each select="ns5:District">
								<csdo:DistrictName>
									<xsl:value-of select="string(.)"/>
								</csdo:DistrictName>
							</xsl:for-each>
							<xsl:for-each select="ns5:Town">
								<csdo:CityName>
									<xsl:value-of select="string(.)"/>
								</csdo:CityName>
							</xsl:for-each>
							<xsl:for-each select="ns5:City">
								<csdo:SettlementName>
									<xsl:value-of select="string(.)"/>
								</csdo:SettlementName>
							</xsl:for-each>
							<xsl:for-each select="ns5:StreetHouse">
								<csdo:StreetName>
									<xsl:value-of select="string(.)"/>
								</csdo:StreetName>
							</xsl:for-each>
							<xsl:for-each select="ns5:House">
								<csdo:BuildingNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:BuildingNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns5:Room">
								<csdo:RoomNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:RoomNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns5:PostalCode">
								<csdo:PostCode>
									<xsl:value-of select="string(.)"/>
								</csdo:PostCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:PostOfficeBoxId">
								<csdo:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</csdo:PostOfficeBoxId>
							</xsl:for-each>
						</ccdo:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="$var52_CommunicationDetails/ns2:Phone">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var52_CommunicationDetails/ns2:Fax">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var52_CommunicationDetails/ns2:Telex">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var52_CommunicationDetails/ns2:E_mail">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns5:SubjectBranch">
						<xsl:variable name="var144_CommunicationDetails" select="ns5:CommunicationDetails"/>
						<xsl:variable name="var145_RFOrganizationFeatures" select="ns2:RFOrganizationFeatures"/>
						<xsl:variable name="var146_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var147_resultof_any" select="boolean(string($var146_result))"/>
						<xsl:variable name="var148_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var149_resultof_any" select="boolean(string($var148_result))"/>
						<xsl:variable name="var150_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var151_resultof_any" select="boolean(string($var150_result))"/>
						<cacdo:SubjectBranchDetails>
							<xsl:for-each select="ns5:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns2:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns5:BusinessEntityTypeCode">
								<xsl:variable name="var152_CodeListId" select="ns5:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var152_CodeListId)) != 'false'"><xsl:for-each select="$var152_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns5:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var162_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var149_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var153_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var153_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var154_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
										<xsl:variable name="var155_result">
											<xsl:for-each select="$var154_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var155_result))) != 'false'">
												<xsl:variable name="var156_result">
													<xsl:for-each select="$var154_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var156_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var162_result) != 'false')) != 'false'">
								<xsl:variable name="var159_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var149_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var157_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
											<xsl:variable name="var158_result">
												<xsl:for-each select="$var157_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var158_result))) != 'false'">
												<xsl:for-each select="$var157_KGOrganizationFeatures/ns2:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var160_" select="string(string-length(string($var159_val)))"/>
								<xsl:variable name="var161_resultof_equal" select="($var160_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var161_resultof_equal) != 'false') or (($var160_ = '15') or ($var160_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var161_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var160_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var160_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var159_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns5:UITN">
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="ns5:CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:value-of select="string(ns5:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var184_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var147_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var163_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var163_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var164_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
										<xsl:variable name="var165_result">
											<xsl:for-each select="$var164_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var165_result))) != 'false'">
												<xsl:variable name="var166_result">
													<xsl:for-each select="$var164_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var166_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var167_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
												<xsl:variable name="var168_result">
													<xsl:for-each select="$var167_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var168_result))) != 'false'">
														<xsl:variable name="var169_result">
															<xsl:for-each select="$var167_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var169_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var170_RAOrganizationFeatures" select="ns2:RAOrganizationFeatures"/>
														<xsl:variable name="var171_result">
															<xsl:for-each select="$var170_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var171_result))) != 'false'">
																<xsl:variable name="var172_result">
																	<xsl:for-each select="$var170_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var172_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var173_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
																<xsl:variable name="var174_result">
																	<xsl:for-each select="$var173_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var174_result))) != 'false'">
																		<xsl:variable name="var175_result">
																			<xsl:for-each select="$var173_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var175_result))"/>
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
							<xsl:if test="string((string($var184_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var147_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var176_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
											<xsl:variable name="var177_result">
												<xsl:for-each select="$var176_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var177_result))) != 'false'">
													<xsl:for-each select="$var176_RKOrganizationFeatures/ns2:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var178_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
													<xsl:variable name="var179_result">
														<xsl:for-each select="$var178_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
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
															<xsl:for-each select="$var178_RBOrganizationFeatures/ns2:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var180_RAOrganizationFeatures" select="ns2:RAOrganizationFeatures"/>
															<xsl:variable name="var181_result">
																<xsl:for-each select="$var180_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var181_result))) != 'false'">
																	<xsl:for-each select="$var180_RAOrganizationFeatures/ns2:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var182_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
																	<xsl:variable name="var183_result">
																		<xsl:for-each select="$var182_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var183_result))) != 'false'">
																		<xsl:for-each select="$var182_KGOrganizationFeatures/ns2:KGINN">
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
							<xsl:variable name="var186_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var151_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var185_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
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
							</xsl:variable>
							<xsl:if test="string((string($var186_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var151_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns5:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns5:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns5:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns5:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns5:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns5:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns5:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns5:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns5:PostalCode">
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:E_mail">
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
					<xsl:for-each select="$var50_DTSoutBuyer//ns4:EqualIndicator">
						<xsl:variable name="var217_resultof_cast" select="string(.)"/>
						<casdo:EqualIndicator>
							<xsl:value-of select="string(((normalize-space($var217_resultof_cast) = 'true') or (normalize-space($var217_resultof_cast) = '1')))"/>
						</casdo:EqualIndicator>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns4:ExchangePostOfficeCode">
						<casdo:ExchangePostOfficeCode>
							<xsl:value-of select="string(.)"/>
						</casdo:ExchangePostOfficeCode>
					</xsl:for-each>
					<xsl:for-each select="$var50_DTSoutBuyer/ns4:SubjectAdditionalCode">
						<casdo:SubjectAdditionalCode>
							<xsl:value-of select="string(.)"/>
						</casdo:SubjectAdditionalCode>
					</xsl:for-each>
				</cacdo:BuyerDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<xsl:variable name="var97_DTSoutDeclarant" select="ns3:DTSoutDeclarant"/>
				<xsl:variable name="var98_CommunicationDetails" select="$var97_DTSoutDeclarant/ns5:CommunicationDetails"/>
				<xsl:variable name="var99_RFOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RFOrganizationFeatures"/>
				<xsl:variable name="var100_result">
					<xsl:for-each select="$var99_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var101_resultof_any" select="boolean(string($var100_result))"/>
				<xsl:variable name="var102_result">
					<xsl:for-each select="$var99_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:INN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var103_resultof_any" select="boolean(string($var102_result))"/>
				<xsl:variable name="var104_result">
					<xsl:for-each select="$var99_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var105_resultof_any" select="boolean(string($var104_result))"/>
				<cacdo:DeclarantDetails>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:CountryA2Code">
						<csdo:UnifiedCountryCode>
							<xsl:attribute name="codeListId">2021</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</csdo:UnifiedCountryCode>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns2:OrganizationName">
						<csdo:SubjectName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectName>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns2:ShortName">
						<csdo:SubjectBriefName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectBriefName>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:BusinessEntityTypeCode">
						<xsl:variable name="var106_CodeListId" select="ns5:CodeListId"/>
						<csdo:BusinessEntityTypeCode>
							<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var106_CodeListId)) != 'false'"><xsl:for-each select="$var106_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:value-of select="string(ns5:UnifiedCode)"/>
						</csdo:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:BusinessEntityTypeName">
						<csdo:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</csdo:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:variable name="var116_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var105_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var107_result">
									<xsl:for-each select="$var99_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var107_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var108_KGOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:KGOrganizationFeatures"/>
								<xsl:variable name="var109_result">
									<xsl:for-each select="$var108_KGOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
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
										<xsl:variable name="var110_result">
											<xsl:for-each select="$var108_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var110_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var116_result) != 'false')) != 'false'">
						<xsl:variable name="var113_val">
							<xsl:choose>
								<xsl:when test="string((string((string($var105_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var99_RFOrganizationFeatures/ns2:OGRN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var111_KGOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:KGOrganizationFeatures"/>
									<xsl:variable name="var112_result">
										<xsl:for-each select="$var111_KGOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string(boolean(string($var112_result))) != 'false'">
										<xsl:for-each select="$var111_KGOrganizationFeatures/ns2:KGOKPO">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<xsl:variable name="var114_" select="string(string-length(string($var113_val)))"/>
						<xsl:variable name="var115_resultof_equal" select="($var114_ = '13')"/>
						<csdo:BusinessEntityId>
							<xsl:if test="string(((string($var115_resultof_equal) != 'false') or (($var114_ = '15') or ($var114_ = '8')))) != 'false'">
								<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var115_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var114_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var114_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
							</xsl:if>
							<xsl:value-of select="string($var113_val)"/>
						</csdo:BusinessEntityId>
					</xsl:if>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:UITN">
						<casdo:CAUniqueCustomsNumberId>
							<xsl:for-each select="ns5:CountryCode">
								<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
							</xsl:for-each>
							<xsl:value-of select="string(ns5:UITNCode)"/>
						</casdo:CAUniqueCustomsNumberId>
					</xsl:for-each>
					<xsl:variable name="var138_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var103_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var117_result">
									<xsl:for-each select="$var99_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var117_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var118_RKOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RKOrganizationFeatures"/>
								<xsl:variable name="var119_result">
									<xsl:for-each select="$var118_RKOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var119_result))) != 'false'">
										<xsl:variable name="var120_result">
											<xsl:for-each select="$var118_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:BIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var120_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var121_RBOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RBOrganizationFeatures"/>
										<xsl:variable name="var122_result">
											<xsl:for-each select="$var121_RBOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var122_result))) != 'false'">
												<xsl:variable name="var123_result">
													<xsl:for-each select="$var121_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var123_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var124_RAOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RAOrganizationFeatures"/>
												<xsl:variable name="var125_result">
													<xsl:for-each select="$var124_RAOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var125_result))) != 'false'">
														<xsl:variable name="var126_result">
															<xsl:for-each select="$var124_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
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
														<xsl:variable name="var127_KGOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:KGOrganizationFeatures"/>
														<xsl:variable name="var128_result">
															<xsl:for-each select="$var127_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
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
																	<xsl:for-each select="$var127_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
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
					<xsl:if test="string((string($var138_result) != 'false')) != 'false'">
						<csdo:TaxpayerId>
							<xsl:choose>
								<xsl:when test="string((string((string($var103_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var99_RFOrganizationFeatures/ns2:INN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var130_RKOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RKOrganizationFeatures"/>
									<xsl:variable name="var131_result">
										<xsl:for-each select="$var130_RKOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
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
											<xsl:for-each select="$var130_RKOrganizationFeatures/ns2:BIN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var132_RBOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RBOrganizationFeatures"/>
											<xsl:variable name="var133_result">
												<xsl:for-each select="$var132_RBOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var133_result))) != 'false'">
													<xsl:for-each select="$var132_RBOrganizationFeatures/ns2:UNP">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var134_RAOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:RAOrganizationFeatures"/>
													<xsl:variable name="var135_result">
														<xsl:for-each select="$var134_RAOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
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
															<xsl:for-each select="$var134_RAOrganizationFeatures/ns2:UNN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var136_KGOrganizationFeatures" select="$var97_DTSoutDeclarant/ns2:KGOrganizationFeatures"/>
															<xsl:variable name="var137_result">
																<xsl:for-each select="$var136_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:if test="string(boolean(string($var137_result))) != 'false'">
																<xsl:for-each select="$var136_KGOrganizationFeatures/ns2:KGINN">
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
					<xsl:variable name="var140_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var101_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var139_result">
									<xsl:for-each select="$var99_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var139_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="false()"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var140_result) != 'false')) != 'false'">
						<csdo:TaxRegistrationReasonCode>
							<xsl:if test="string((string((string($var101_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:for-each select="$var99_RFOrganizationFeatures/ns2:KPP">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</csdo:TaxRegistrationReasonCode>
					</xsl:if>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:PersonId">
						<casdo:PersonId>
							<xsl:value-of select="string(.)"/>
						</casdo:PersonId>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:IdentityCard">
						<xsl:variable name="var141_IdentityCardName" select="ns5:IdentityCardName"/>
						<xsl:variable name="var142_resultof_exists" select="boolean($var141_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardCode">
								<csdo:IdentityDocKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var142_resultof_exists) != 'false') or boolean(ns5:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var142_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var141_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var143_FullIdentityCardName" select="ns5:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var143_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var143_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns5:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns5:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:SubjectAddressDetails">
						<ccdo:SubjectAddressDetails>
							<xsl:for-each select="ns5:AddressKindCode">
								<csdo:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:TerritoryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:Region">
								<csdo:RegionName>
									<xsl:value-of select="string(.)"/>
								</csdo:RegionName>
							</xsl:for-each>
							<xsl:for-each select="ns5:District">
								<csdo:DistrictName>
									<xsl:value-of select="string(.)"/>
								</csdo:DistrictName>
							</xsl:for-each>
							<xsl:for-each select="ns5:Town">
								<csdo:CityName>
									<xsl:value-of select="string(.)"/>
								</csdo:CityName>
							</xsl:for-each>
							<xsl:for-each select="ns5:City">
								<csdo:SettlementName>
									<xsl:value-of select="string(.)"/>
								</csdo:SettlementName>
							</xsl:for-each>
							<xsl:for-each select="ns5:StreetHouse">
								<csdo:StreetName>
									<xsl:value-of select="string(.)"/>
								</csdo:StreetName>
							</xsl:for-each>
							<xsl:for-each select="ns5:House">
								<csdo:BuildingNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:BuildingNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns5:Room">
								<csdo:RoomNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:RoomNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns5:PostalCode">
								<csdo:PostCode>
									<xsl:value-of select="string(.)"/>
								</csdo:PostCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:PostOfficeBoxId">
								<csdo:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</csdo:PostOfficeBoxId>
							</xsl:for-each>
						</ccdo:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="$var98_CommunicationDetails/ns2:Phone">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var98_CommunicationDetails/ns2:Fax">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var98_CommunicationDetails/ns2:Telex">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var98_CommunicationDetails/ns2:E_mail">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var97_DTSoutDeclarant/ns5:SubjectBranch">
						<xsl:variable name="var144_CommunicationDetails" select="ns5:CommunicationDetails"/>
						<xsl:variable name="var145_RFOrganizationFeatures" select="ns2:RFOrganizationFeatures"/>
						<xsl:variable name="var146_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var147_resultof_any" select="boolean(string($var146_result))"/>
						<xsl:variable name="var148_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var149_resultof_any" select="boolean(string($var148_result))"/>
						<xsl:variable name="var150_result">
							<xsl:for-each select="$var145_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var151_resultof_any" select="boolean(string($var150_result))"/>
						<cacdo:SubjectBranchDetails>
							<xsl:for-each select="ns5:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns2:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns5:BusinessEntityTypeCode">
								<xsl:variable name="var152_CodeListId" select="ns5:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var152_CodeListId)) != 'false'"><xsl:for-each select="$var152_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns5:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var162_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var149_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var153_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var153_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var154_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
										<xsl:variable name="var155_result">
											<xsl:for-each select="$var154_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var155_result))) != 'false'">
												<xsl:variable name="var156_result">
													<xsl:for-each select="$var154_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var156_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var162_result) != 'false')) != 'false'">
								<xsl:variable name="var159_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var149_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var157_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
											<xsl:variable name="var158_result">
												<xsl:for-each select="$var157_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var158_result))) != 'false'">
												<xsl:for-each select="$var157_KGOrganizationFeatures/ns2:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var160_" select="string(string-length(string($var159_val)))"/>
								<xsl:variable name="var161_resultof_equal" select="($var160_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var161_resultof_equal) != 'false') or (($var160_ = '15') or ($var160_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var161_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var160_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var160_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var159_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns5:UITN">
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="ns5:CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:value-of select="string(ns5:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var184_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var147_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var163_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var163_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var164_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
										<xsl:variable name="var165_result">
											<xsl:for-each select="$var164_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var165_result))) != 'false'">
												<xsl:variable name="var166_result">
													<xsl:for-each select="$var164_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var166_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var167_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
												<xsl:variable name="var168_result">
													<xsl:for-each select="$var167_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var168_result))) != 'false'">
														<xsl:variable name="var169_result">
															<xsl:for-each select="$var167_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var169_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var170_RAOrganizationFeatures" select="ns2:RAOrganizationFeatures"/>
														<xsl:variable name="var171_result">
															<xsl:for-each select="$var170_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var171_result))) != 'false'">
																<xsl:variable name="var172_result">
																	<xsl:for-each select="$var170_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var172_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var173_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
																<xsl:variable name="var174_result">
																	<xsl:for-each select="$var173_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var174_result))) != 'false'">
																		<xsl:variable name="var175_result">
																			<xsl:for-each select="$var173_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var175_result))"/>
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
							<xsl:if test="string((string($var184_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var147_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var176_RKOrganizationFeatures" select="ns2:RKOrganizationFeatures"/>
											<xsl:variable name="var177_result">
												<xsl:for-each select="$var176_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns2:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var177_result))) != 'false'">
													<xsl:for-each select="$var176_RKOrganizationFeatures/ns2:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var178_RBOrganizationFeatures" select="ns2:RBOrganizationFeatures"/>
													<xsl:variable name="var179_result">
														<xsl:for-each select="$var178_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns2:UNP)) != 'false'">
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
															<xsl:for-each select="$var178_RBOrganizationFeatures/ns2:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var180_RAOrganizationFeatures" select="ns2:RAOrganizationFeatures"/>
															<xsl:variable name="var181_result">
																<xsl:for-each select="$var180_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns2:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var181_result))) != 'false'">
																	<xsl:for-each select="$var180_RAOrganizationFeatures/ns2:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var182_KGOrganizationFeatures" select="ns2:KGOrganizationFeatures"/>
																	<xsl:variable name="var183_result">
																		<xsl:for-each select="$var182_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns2:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var183_result))) != 'false'">
																		<xsl:for-each select="$var182_KGOrganizationFeatures/ns2:KGINN">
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
							<xsl:variable name="var186_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var151_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var185_result">
											<xsl:for-each select="$var145_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns2:KPP)) != 'false'">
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
							</xsl:variable>
							<xsl:if test="string((string($var186_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var151_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var145_RFOrganizationFeatures/ns2:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns5:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns5:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns5:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns5:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns5:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns5:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns5:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns5:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns5:PostalCode">
										<csdo:PostCode>
											<xsl:value-of select="string(.)"/>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns5:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var144_CommunicationDetails/ns2:E_mail">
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
					<xsl:for-each select="$var97_DTSoutDeclarant/ns4:AEORegistryIdDetails">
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
			<xsl:for-each select="$var1_DTSoutCU/ns3:DeliveryTerms">
				<xsl:variable name="var187_DeliveryPlace" select="ns2:DeliveryPlace"/>
				<xsl:variable name="var188_resultof_exists" select="boolean($var187_DeliveryPlace)"/>
				<cacdo:DeliveryTermsDetails>
					<xsl:for-each select="ns2:DeliveryTermsStringCode">
						<casdo:DeliveryTermsCode>
							<xsl:attribute name="codeListId">2014</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</casdo:DeliveryTermsCode>
					</xsl:for-each>
					<xsl:if test="string(((string($var188_resultof_exists) != 'false') or boolean(ns2:TransferPlace))) != 'false'">
						<xsl:variable name="var190_result">
							<xsl:choose>
								<xsl:when test="string((string($var188_resultof_exists) != 'false')) != 'false'">
									<xsl:for-each select="$var187_DeliveryPlace">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var189_TransferPlace" select="ns2:TransferPlace"/>
									<xsl:if test="string(boolean($var189_TransferPlace)) != 'false'">
										<xsl:for-each select="$var189_TransferPlace">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<casdo:PlaceName>
							<xsl:value-of select="substring($var190_result, '1', '120')"/>
						</casdo:PlaceName>
					</xsl:if>
					<xsl:for-each select="ns2:DeliveryTermsRBCode">
						<casdo:DeliveryKindCode>
							<xsl:value-of select="string(.)"/>
						</casdo:DeliveryKindCode>
					</xsl:for-each>
				</cacdo:DeliveryTermsDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU[(string(number(string(ns3:FormDTS))) = '1')]">
				<xsl:variable name="var192_DTSSellingLimitation" select="ns3:DTSSellingLimitation"/>
				<xsl:variable name="var193_DTSInvoiceDocuments" select="ns3:DTSInvoiceDocuments"/>
				<xsl:variable name="var194_DTSBuyerSellerDependence" select="ns3:DTSBuyerSellerDependence"/>
				<xsl:variable name="var195_DTSAdditionalPayments" select="ns3:DTSAdditionalPayments"/>
				<xsl:variable name="var196_resultof_exists" select="boolean($var192_DTSSellingLimitation)"/>
				<xsl:variable name="var197_resultof_exists" select="boolean($var195_DTSAdditionalPayments)"/>
				<xsl:variable name="var198_val">
					<xsl:choose>
						<xsl:when test="string((string($var197_resultof_exists) != 'false')) != 'false'">
							<xsl:for-each select="$var195_DTSAdditionalPayments">
								<xsl:value-of select="string(ns1:Column9A)"/>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="'fasle'"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="var199_val">
					<xsl:choose>
						<xsl:when test="string((string($var196_resultof_exists) != 'false')) != 'false'">
							<xsl:for-each select="$var192_DTSSellingLimitation">
								<xsl:value-of select="string(ns1:Column8B)"/>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="'fasle'"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="var200_val">
					<xsl:choose>
						<xsl:when test="string((string($var196_resultof_exists) != 'false')) != 'false'">
							<xsl:for-each select="$var192_DTSSellingLimitation">
								<xsl:value-of select="string(ns1:Column8A)"/>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="'fasle'"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="var201_val">
					<xsl:choose>
						<xsl:when test="string(boolean($var194_DTSBuyerSellerDependence)) != 'false'">
							<xsl:for-each select="$var194_DTSBuyerSellerDependence">
								<xsl:value-of select="string(ns1:Column7A)"/>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="'fasle'"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="var202_val">
					<xsl:choose>
						<xsl:when test="string((string($var197_resultof_exists) != 'false')) != 'false'">
							<xsl:for-each select="$var195_DTSAdditionalPayments">
								<xsl:value-of select="string(ns1:Column9B)"/>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="'fasle'"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<cacdo:CVDMethod1Details>
					<xsl:for-each select="$var193_DTSInvoiceDocuments[(string(number(string(ns1:PositionNumber))) = '4')]">
						<cacdo:PaymentInvoiceDetails>
							<xsl:for-each select="ns1:PresentedDocumentModeCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
						</cacdo:PaymentInvoiceDetails>
					</xsl:for-each>
					<xsl:variable name="var203_result">
						<xsl:for-each select="$var193_DTSInvoiceDocuments">
							<xsl:choose>
								<xsl:when test="string((string(number(string(ns1:PositionNumber))) = '4')) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(not(boolean(string($var203_result)))) != 'false'">
						<cacdo:PaymentInvoiceDetails>
							<csdo:DocName>не указано</csdo:DocName>
						</cacdo:PaymentInvoiceDetails>
					</xsl:if>
					<xsl:for-each select="$var193_DTSInvoiceDocuments[(string(number(string(ns1:PositionNumber))) = '5')]">
						<cacdo:ContractDetails>
							<xsl:for-each select="ns1:PresentedDocumentModeCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
						</cacdo:ContractDetails>
					</xsl:for-each>
					<xsl:variable name="var204_result">
						<xsl:for-each select="$var193_DTSInvoiceDocuments">
							<xsl:choose>
								<xsl:when test="string((string(number(string(ns1:PositionNumber))) = '5')) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(not(boolean(string($var204_result)))) != 'false'">
						<cacdo:ContractDetails>
							<csdo:DocName>не указано</csdo:DocName>
						</cacdo:ContractDetails>
					</xsl:if>
					<xsl:for-each select="$var193_DTSInvoiceDocuments[(string(number(string(ns1:PositionNumber))) = '6')]">
						<ccdo:DocV4Details>
							<xsl:for-each select="ns1:PresentedDocumentModeCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
						</ccdo:DocV4Details>
					</xsl:for-each>
					<cacdo:BuyerSellerRelationDetails>
						<casdo:RelationIndicator>
							<xsl:value-of select="string(((normalize-space(string($var201_val)) = 'true') or (normalize-space(string($var201_val)) = '1')))"/>
						</casdo:RelationIndicator>
						<xsl:for-each select="$var194_DTSBuyerSellerDependence/ns1:Column7B">
							<xsl:variable name="var205_resultof_cast" select="string(.)"/>
							<casdo:PriceInfluenceIndicator>
								<xsl:value-of select="string(((normalize-space($var205_resultof_cast) = 'true') or (normalize-space($var205_resultof_cast) = '1')))"/>
							</casdo:PriceInfluenceIndicator>
						</xsl:for-each>
						<xsl:for-each select="$var194_DTSBuyerSellerDependence/ns1:Column7C">
							<xsl:variable name="var206_resultof_cast" select="string(.)"/>
							<casdo:ApproximateValueIndicator>
								<xsl:value-of select="string(((normalize-space($var206_resultof_cast) = 'true') or (normalize-space($var206_resultof_cast) = '1')))"/>
							</casdo:ApproximateValueIndicator>
						</xsl:for-each>
					</cacdo:BuyerSellerRelationDetails>
					<cacdo:GoodsUseRestrictionDetails>
						<casdo:RestrictionIndicator>
							<xsl:value-of select="string(((normalize-space(string($var200_val)) = 'true') or (normalize-space(string($var200_val)) = '1')))"/>
						</casdo:RestrictionIndicator>
						<casdo:ValueConditionIndicator>
							<xsl:value-of select="string(((normalize-space(string($var199_val)) = 'true') or (normalize-space(string($var199_val)) = '1')))"/>
						</casdo:ValueConditionIndicator>
					</cacdo:GoodsUseRestrictionDetails>
					<cacdo:BuyerSellerFeeDetails>
						<casdo:RoyaltyFeeIndicator>
							<xsl:value-of select="string(((normalize-space(string($var198_val)) = 'true') or (normalize-space(string($var198_val)) = '1')))"/>
						</casdo:RoyaltyFeeIndicator>
						<casdo:SubsequentResaleIndicator>
							<xsl:value-of select="string(((normalize-space(string($var202_val)) = 'true') or (normalize-space(string($var202_val)) = '1')))"/>
						</casdo:SubsequentResaleIndicator>
					</cacdo:BuyerSellerFeeDetails>
				</cacdo:CVDMethod1Details>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU[(string(number(string(ns3:FormDTS))) = '2')]">
				<xsl:variable name="var_CustomsDocIdDetails" select="ns1:CustomsDocIdDetails"/>
				<xsl:variable name="var207_ReasonApplyMethod" select="ns3:ReasonApplyMethod"/>
				<xsl:variable name="var208_DTSInvoiceDocuments" select="ns3:DTSInvoiceDocuments"/>
				<xsl:variable name="var209_result">
					<xsl:for-each select="$var207_ReasonApplyMethod">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:ReasonDescription)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var210_resultof_any" select="boolean(string($var209_result))"/>
				<cacdo:CVDOtherMethodDetails>
					<xsl:for-each select="$var208_DTSInvoiceDocuments[(string(number(string(ns1:PositionNumber))) = '4')]">
						<ccdo:DocV4Details>
							<xsl:for-each select="ns1:PresentedDocumentModeCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
						</ccdo:DocV4Details>
					</xsl:for-each>
					<xsl:variable name="var211_result">
						<xsl:for-each select="$var208_DTSInvoiceDocuments">
							<xsl:choose>
								<xsl:when test="string((string(number(string(ns1:PositionNumber))) = '4')) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(not(boolean(string($var211_result)))) != 'false'">
						<ccdo:DocV4Details>
							<csdo:DocName>не указано</csdo:DocName>
						</ccdo:DocV4Details>
					</xsl:if>
					<xsl:for-each select="$var208_DTSInvoiceDocuments[(string(number(string(ns1:PositionNumber))) = '5')]">
						<cacdo:CVDDecisionDocDetails>
							<xsl:for-each select="ns1:PresentedDocumentModeCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
						</cacdo:CVDDecisionDocDetails>
					</xsl:for-each>
					<xsl:for-each select="$var208_DTSInvoiceDocuments[(string(number(string(ns1:PositionNumber))) = '8')]">
						<cacdo:CVDEvidenceDocumentDetails>
							<xsl:for-each select="ns1:ConsignmentItemOrdinal">
								<casdo:ConsignmentItemOrdinal>
									<xsl:value-of select="string(.)"/>
								</casdo:ConsignmentItemOrdinal>
							</xsl:for-each>
							<ccdo:DocV4Details>
								<xsl:for-each select="ns1:PresentedDocumentModeCode">
									<csdo:DocKindCode>
										<xsl:attribute name="codeListId">2009</xsl:attribute>
										<xsl:value-of select="string(.)"/>
									</csdo:DocKindCode>
								</xsl:for-each>
								<xsl:for-each select="ns2:PrDocumentName">
									<csdo:DocName>
										<xsl:value-of select="string(.)"/>
									</csdo:DocName>
								</xsl:for-each>
								<xsl:for-each select="ns2:PrDocumentNumber">
									<csdo:DocId>
										<xsl:value-of select="string(.)"/>
									</csdo:DocId>
								</xsl:for-each>
								<xsl:for-each select="ns2:PrDocumentDate">
									<csdo:DocCreationDate>
										<xsl:value-of select="string(.)"/>
									</csdo:DocCreationDate>
								</xsl:for-each>
							</ccdo:DocV4Details>
							<xsl:for-each select="ns1:CustomsDocIdDetails">
								<cacdo:CustomsDocIdDetails>
									<csdo:CustomsOfficeCode>
										<xsl:value-of select="string(ns2:CustomsCode)"/>
									</csdo:CustomsOfficeCode>
									<csdo:DocCreationDate>
										<xsl:value-of select="string(ns2:RegistrationDate)"/>
									</csdo:DocCreationDate>
									<casdo:CustomsDocumentId>
										<xsl:value-of select="string(ns2:GTDNumber)"/>
									</casdo:CustomsDocumentId>
									<xsl:for-each select="ns1:Code">
										<casdo:CustomsDocumentOrdinalId>
											<xsl:value-of select="string(.)"/>
										</casdo:CustomsDocumentOrdinalId>
									</xsl:for-each>
								</cacdo:CustomsDocIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns1:DTConsignmentItemOrdinal">
								<casdo:DTConsignmentItemOrdinal>
									<xsl:value-of select="string(.)"/>
								</casdo:DTConsignmentItemOrdinal>
							</xsl:for-each>
						</cacdo:CVDEvidenceDocumentDetails>
					</xsl:for-each>
					<xsl:variable name="var212_result">
						<xsl:for-each select="$var208_DTSInvoiceDocuments">
							<xsl:choose>
								<xsl:when test="string((string(number(string(ns1:PositionNumber))) = '8')) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(not(boolean(string($var212_result)))) != 'false'">
						<cacdo:CVDEvidenceDocumentDetails>
							<ccdo:DocV4Details>
								<csdo:DocName>не указано</csdo:DocName>
							</ccdo:DocV4Details>
						</cacdo:CVDEvidenceDocumentDetails>
					</xsl:if>
					<xsl:variable name="var218_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var210_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var213_result">
									<xsl:for-each select="$var207_ReasonApplyMethod">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:ReasonDescription)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var213_result))) != 'false'">
										<xsl:variable name="var214_result">
											<xsl:for-each select="$var207_ReasonApplyMethod">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:ReasonDescription)) != 'false'">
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
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="true()"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var218_result) != 'false')) != 'false'">
						<xsl:call-template name="splitBy">
							<xsl:with-param name="nodeName" select="'MethodReasonText'"/>
							<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
							<xsl:with-param name="nodePrefix" select="'casdo'"/>
							<xsl:with-param name="text">
								<xsl:choose>
									<xsl:when test="string((string((string($var210_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var215_result">
											<xsl:for-each select="$var207_ReasonApplyMethod">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:ReasonDescription)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:if test="string(boolean(string($var215_result))) != 'false'">
											<xsl:variable name="var216_result">
												<xsl:for-each select="$var207_ReasonApplyMethod">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:ReasonDescription)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var216_result))) != 'false'">
												<xsl:variable name="var217_result">
													<xsl:for-each select="$var207_ReasonApplyMethod/ns1:ReasonDescription">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="$var217_result"/>
											</xsl:if>
										</xsl:if>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'не указано'"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:with-param>
							<xsl:with-param name="chunkSize" select="'250'"/>
						</xsl:call-template>
					</xsl:if>
				</cacdo:CVDOtherMethodDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns3:DTSout_CUGoodsCustomsCost">
				<xsl:variable name="var219_DTSCUCustomsCostCalculation" select="ns3:DTS_CUCustomsCostCalculation"/>
				<xsl:variable name="var220_MethodNumberCode" select="ns3:MethodNumberCode"/>
				<xsl:variable name="var221_resultof_cast" select="string(number(string(ns3:GTDGoodsNumber)))"/>
				<cacdo:CVDGoodsItemDetails>
					<casdo:ConsignmentItemOrdinal>
						<xsl:value-of select="$var221_resultof_cast"/>
					</casdo:ConsignmentItemOrdinal>
					<xsl:for-each select="ns3:GoodsSerialNumberRB">
						<casdo:CDVConsignmentItemOrdinal>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:CDVConsignmentItemOrdinal>
					</xsl:for-each>
					<xsl:for-each select="ns3:SheetGoodsSerialNumber">
						<casdo:PageConsignmentItemOrdinal>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:PageConsignmentItemOrdinal>
					</xsl:for-each>
					<casdo:PageOrdinal>
						<xsl:value-of select="string(number(string(ns3:SheetNumber)))"/>
					</casdo:PageOrdinal>
					<csdo:CommodityCode>
						<xsl:value-of select="string(ns3:GoodsTNVEDCode)"/>
					</csdo:CommodityCode>
					<casdo:ValuationMethodCode>
						<xsl:attribute name="codeListId">2005</xsl:attribute>
						<xsl:choose>
							<xsl:when test="string(boolean($var220_MethodNumberCode)) != 'false'">
								<xsl:for-each select="$var220_MethodNumberCode">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</casdo:ValuationMethodCode>
					<xsl:for-each select="ns3:BaseMethodNumberCode">
						<casdo:BaseValuationMethodCode>
							<xsl:attribute name="codeListId">2005</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</casdo:BaseValuationMethodCode>
					</xsl:for-each>
					<casdo:CustomsValueAmount>
						<xsl:attribute name="currencyCode">RUB</xsl:attribute>
						<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
						<xsl:value-of select="string(number(string(ns3:NationalDeclaredCustomsCost)))"/>
					</casdo:CustomsValueAmount>
					<casdo:CustomsValueAmount>
						<xsl:attribute name="currencyCode">USD</xsl:attribute>
						<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
						<xsl:value-of select="string(number(string(ns3:DollarDeclaredCustomsCost)))"/>
					</casdo:CustomsValueAmount>
					<xsl:for-each select="ns3:ExchangeRate">
						<casdo:ExchangeRate>
							<xsl:attribute name="currencyCode"><xsl:value-of select="string(ns5:CurrencyA3Code)"/></xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:for-each select="ns5:ScaleNumber">
								<xsl:attribute name="scaleNumber"><xsl:value-of select="string(number(string(.)))"/></xsl:attribute>
							</xsl:for-each>
							<xsl:value-of select="string(number(string(ns5:CurrencyRate)))"/>
						</casdo:ExchangeRate>
					</xsl:for-each>
					<xsl:for-each select="$var219_DTSCUCustomsCostCalculation/ns1:DTSMethod1">
						<xsl:variable name="var222_MethodCalculationBasis" select="ns1:Method1CalculationBasis"/>
						<xsl:variable name="var223_IndirectCurrencyCode" select="$var222_MethodCalculationBasis/ns1:IndirectCurrencyCode"/>
						<xsl:variable name="var224_resultof_exists" select="boolean($var223_IndirectCurrencyCode)"/>
						<cacdo:CVDMethod1CalculationDetails>
							<cacdo:Method1BasisCalculationDetails>
								<casdo:InvoicePriceAmount>
									<xsl:attribute name="currencyCode"><xsl:value-of select="string($var222_MethodCalculationBasis/ns1:DealCurrencyCode)"/></xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string($var222_MethodCalculationBasis/ns1:DealCurrencyAmount)))"/>
								</casdo:InvoicePriceAmount>
								<casdo:NationalInvoicePriceAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string($var222_MethodCalculationBasis/ns1:DealNationalAmount)))"/>
								</casdo:NationalInvoicePriceAmount>
								<casdo:PriceCurrencyRate>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:for-each select="$var222_MethodCalculationBasis/ns1:CurrencyQuantity">
										<xsl:attribute name="scaleNumber"><xsl:value-of select="string((string-length(string(number(string(.)))) - number('1')))"/></xsl:attribute>
									</xsl:for-each>
									<xsl:value-of select="string(number(string($var222_MethodCalculationBasis/ns1:DealCurrencyRate)))"/>
								</casdo:PriceCurrencyRate>
								<xsl:for-each select="$var222_MethodCalculationBasis/ns1:IndirectNationalPayment">
									<casdo:NationalIndirectPaymentAmount>
										<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string((string($var224_resultof_exists) != 'false')) != 'false'"><xsl:for-each select="$var223_IndirectCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:NationalIndirectPaymentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var222_MethodCalculationBasis/ns1:IndirectCurrencyRate">
									<casdo:IndirectPaymentCurrencyRate>
										<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string((string($var224_resultof_exists) != 'false')) != 'false'"><xsl:for-each select="$var223_IndirectCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:for-each select="$var222_MethodCalculationBasis/ns1:IndirectCurrencyQuantity">
											<xsl:attribute name="scaleNumber"><xsl:value-of select="string((string-length(string(number(string(.)))) - number('1')))"/></xsl:attribute>
										</xsl:for-each>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:IndirectPaymentCurrencyRate>
								</xsl:for-each>
								<casdo:TotalAmount>
									<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string((string($var224_resultof_exists) != 'false')) != 'false'"><xsl:for-each select="$var223_IndirectCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string($var222_MethodCalculationBasis/ns1:BasisNationalAmount)))"/>
								</casdo:TotalAmount>
							</cacdo:Method1BasisCalculationDetails>
							<xsl:for-each select="ns1:Method1AdditionalSum">
								<cacdo:Method1AddCostsDetails>
									<xsl:for-each select="ns1:AgentBonus">
										<casdo:BrokerageAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:BrokerageAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:PackageExpenses">
										<casdo:PackageValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:PackageValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:StoreCost">
										<casdo:ResourceValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ResourceValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:ProductionToolkitCost">
										<casdo:ToolsValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ToolsValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:WorkingStockCost">
										<casdo:MaterialsValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:MaterialsValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:DesignPayment">
										<casdo:DesignValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:DesignValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:IntellectualPropertyPayment">
										<casdo:RoyaltyAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:RoyaltyAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:SellerIncome">
										<casdo:SubsequentResaleAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:SubsequentResaleAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:BorderPlace">
										<casdo:PlaceName>
											<xsl:value-of select="string(.)"/>
										</casdo:PlaceName>
									</xsl:for-each>
									<xsl:for-each select="ns1:BorderTransportCharges">
										<casdo:TransportValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TransportValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:LoadCharges">
										<casdo:LoadingValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:LoadingValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:InsuranceCharges">
										<casdo:InsuranceValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:InsuranceValueAmount>
									</xsl:for-each>
									<casdo:TotalAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(ns1:TotalAdditionalSum)))"/>
									</casdo:TotalAmount>
								</cacdo:Method1AddCostsDetails>
							</xsl:for-each>
							<xsl:for-each select="ns1:Method1Deduction">
								<cacdo:Method1DeductionDetails>
									<xsl:for-each select="ns1:BuildingAmount">
										<casdo:AssemblyValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:AssemblyValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:UnionTransportCharge">
										<casdo:TransportValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TransportValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns1:UnionTaxPayment">
										<casdo:UnionTaxPaymentAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:UnionTaxPaymentAmount>
									</xsl:for-each>
									<casdo:TotalAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(ns1:TotalDeductionAmount)))"/>
									</casdo:TotalAmount>
								</cacdo:Method1DeductionDetails>
							</xsl:for-each>
						</cacdo:CVDMethod1CalculationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var219_DTSCUCustomsCostCalculation/ns1:DTSMethod236">
						<xsl:variable name="var225_MethodDealCorrect" select="ns1:Method2DealCorrect"/>
						<xsl:variable name="var226_PlusBorderPlace" select="$var225_MethodDealCorrect/ns1:PlusBorderPlace"/>
						<xsl:variable name="var227_MinusBorderPlace" select="$var225_MethodDealCorrect/ns1:MinusBorderPlace"/>
						<xsl:variable name="var228_resultof_exists" select="boolean($var227_MinusBorderPlace)"/>
						<xsl:variable name="var229_resultof_exists" select="boolean($var226_PlusBorderPlace)"/>
						<cacdo:CVDMethod236CalculationDetails>
							<casdo:IdenticalGoodsValueAmount>
								<xsl:attribute name="currencyCode">RUB</xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string(ns1:Method2Basis/ns1:IdenticalDealNationalAmount)))"/>
							</casdo:IdenticalGoodsValueAmount>
							<cacdo:DeductionAdjustmentsDetails>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:MinusQuantityCorrect">
									<casdo:QuantityAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:QuantityAdjustmentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:MinusCommerceCorrect">
									<casdo:CommercialLevelAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:CommercialLevelAdjustmentAmount>
								</xsl:for-each>
								<xsl:if test="string(((string($var228_resultof_exists) != 'false') or boolean($var225_MethodDealCorrect/ns1:MinusArrivalPlace))) != 'false'">
									<casdo:PlaceName>
										<xsl:choose>
											<xsl:when test="string((string($var228_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var227_MinusBorderPlace">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:for-each select="$var225_MethodDealCorrect/ns1:MinusArrivalPlace">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:otherwise>
										</xsl:choose>
									</casdo:PlaceName>
								</xsl:if>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:MinusBorderTransportCharges">
									<casdo:TransportAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:TransportAdjustmentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:MinusLoadCharges">
									<casdo:LoadingAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:LoadingAdjustmentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:MinusInsuranceCharges">
									<casdo:InsuranceAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:InsuranceAdjustmentAmount>
								</xsl:for-each>
								<casdo:TotalAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string($var225_MethodDealCorrect/ns1:MinusTotalSum)))"/>
								</casdo:TotalAmount>
							</cacdo:DeductionAdjustmentsDetails>
							<cacdo:AdditionsAdjustmentsDetails>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:PlusQuantityCorrect">
									<casdo:QuantityAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:QuantityAdjustmentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:PlusCommerceCorrect">
									<casdo:CommercialLevelAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:CommercialLevelAdjustmentAmount>
								</xsl:for-each>
								<xsl:if test="string(((string($var229_resultof_exists) != 'false') or boolean($var225_MethodDealCorrect/ns1:PlusArrivalPlace))) != 'false'">
									<casdo:PlaceName>
										<xsl:choose>
											<xsl:when test="string((string($var229_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var226_PlusBorderPlace">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:for-each select="$var225_MethodDealCorrect/ns1:PlusArrivalPlace">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:otherwise>
										</xsl:choose>
									</casdo:PlaceName>
								</xsl:if>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:PlusBorderTransportCharges">
									<casdo:TransportAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:TransportAdjustmentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:PlusLoadCharges">
									<casdo:LoadingAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:LoadingAdjustmentAmount>
								</xsl:for-each>
								<xsl:for-each select="$var225_MethodDealCorrect/ns1:PlusInsuranceCharges">
									<casdo:InsuranceAdjustmentAmount>
										<xsl:attribute name="currencyCode">RUB</xsl:attribute>
										<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
										<xsl:value-of select="string(number(string(.)))"/>
									</casdo:InsuranceAdjustmentAmount>
								</xsl:for-each>
								<casdo:TotalAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string($var225_MethodDealCorrect/ns1:PlusTotalSum)))"/>
								</casdo:TotalAmount>
							</cacdo:AdditionsAdjustmentsDetails>
							<casdo:CAValueAmount>
								<xsl:attribute name="currencyCode">RUB</xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string($var225_MethodDealCorrect/ns1:TotalDealCorrect)))"/>
							</casdo:CAValueAmount>
							<xsl:for-each select="ns1:IdenticalGoodsQuantity">
								<xsl:variable name="var230_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:IdenticalGoodsMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var230_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var230_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
										<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
									</casdo:GoodsMeasure>
									<xsl:for-each select="ns1:MeasureUnitQualifierName">
										<casdo:MeasureUnitAbbreviationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:MeasureUnitAbbreviationCode>
									</xsl:for-each>
								</cacdo:IdenticalGoodsMeasureDetails>
							</xsl:for-each>
							<xsl:for-each select="ns1:DeclaratedGoodsQuantity">
								<xsl:variable name="var231_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:GoodsMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var231_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var231_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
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
						</cacdo:CVDMethod236CalculationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var219_DTSCUCustomsCostCalculation/ns1:DTSMethod46">
						<xsl:variable name="var232_" select="'2016'"/>
						<xsl:variable name="var233_MethodDeduction" select="ns1:Method46Deduction"/>
						<xsl:variable name="var234_DeclaratedGoodsQuantity" select="ns1:DeclaratedGoodsQuantity"/>
						<xsl:variable name="var235_MethodBasis" select="ns1:Method46Basis"/>
						<xsl:variable name="var236_MeasureUnitQualifierCode" select="$var234_DeclaratedGoodsQuantity/ns1:MeasureUnitQualifierCode"/>
						<xsl:variable name="var237_IdenticalDealCode" select="$var235_MethodBasis/ns1:IdenticalDealCode"/>
						<cacdo:CVDMethod46CalculationDetails>
							<casdo:GoodsUnitPriceAmount>
								<xsl:attribute name="currencyCode">RUB</xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string($var235_MethodBasis/ns1:IdenticalDealNationalPrice)))"/>
							</casdo:GoodsUnitPriceAmount>
							<csdo:UnifiedMeasurementUnitCode>
								<xsl:attribute name="codeListId"><xsl:value-of select="$var232_"/></xsl:attribute>
								<xsl:choose>
									<xsl:when test="string(boolean($var237_IdenticalDealCode)) != 'false'">
										<xsl:for-each select="$var237_IdenticalDealCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'000'"/>
									</xsl:otherwise>
								</xsl:choose>
							</csdo:UnifiedMeasurementUnitCode>
							<xsl:for-each select="$var233_MethodDeduction">
								<casdo:ProfitAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:AgentCharge)))"/>
								</casdo:ProfitAmount>
							</xsl:for-each>
							<xsl:for-each select="$var233_MethodDeduction">
								<casdo:TransportValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:UnionTransportCharge)))"/>
								</casdo:TransportValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var233_MethodDeduction">
								<casdo:UnionTaxPaymentAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:UnionTaxPayment)))"/>
								</casdo:UnionTaxPaymentAmount>
							</xsl:for-each>
							<xsl:for-each select="$var233_MethodDeduction">
								<casdo:ProcessingValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:ProcessingAddedCost)))"/>
								</casdo:ProcessingValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var233_MethodDeduction">
								<casdo:TotalAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:TotalDeductionAmount)))"/>
								</casdo:TotalAmount>
							</xsl:for-each>
							<cacdo:GoodsMeasureDetails>
								<casdo:GoodsMeasure>
									<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var236_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var236_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId"><xsl:value-of select="$var232_"/></xsl:attribute>
									<xsl:value-of select="string(number(string($var234_DeclaratedGoodsQuantity/ns1:GoodsQuantity)))"/>
								</casdo:GoodsMeasure>
								<xsl:for-each select="$var234_DeclaratedGoodsQuantity/ns1:MeasureUnitQualifierName">
									<casdo:MeasureUnitAbbreviationCode>
										<xsl:value-of select="string(.)"/>
									</casdo:MeasureUnitAbbreviationCode>
								</xsl:for-each>
							</cacdo:GoodsMeasureDetails>
						</cacdo:CVDMethod46CalculationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var219_DTSCUCustomsCostCalculation/ns1:DTSMethod56">
						<xsl:variable name="var238_MethodBasis" select="ns1:Method56Basis"/>
						<cacdo:CVDMethod56CalculationDetails>
							<xsl:for-each select="$var238_MethodBasis/ns1:ProductionStoreExpense">
								<casdo:ProductionValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:ProductionValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:PackageExpenses">
								<casdo:PackageValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:PackageValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:DesignPaymentProduction">
								<casdo:DesignUnionValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:DesignUnionValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:StoreCost">
								<casdo:ResourceValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:ResourceValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:ProductionToolkitCost">
								<casdo:ToolsValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:ToolsValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:ConsumablesCost">
								<casdo:MaterialsValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:MaterialsValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:DesignPayment">
								<casdo:DesignValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:DesignValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:AddProductionValueAmount">
								<casdo:AddProductionValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:AddProductionValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:CommerceExpense">
								<casdo:ProfitAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:ProfitAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:BorderPlace">
								<casdo:PlaceName>
									<xsl:value-of select="string(.)"/>
								</casdo:PlaceName>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:BorderTransportCharges">
								<casdo:TransportValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:TransportValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:LoadCharges">
								<casdo:LoadingValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:LoadingValueAmount>
							</xsl:for-each>
							<xsl:for-each select="$var238_MethodBasis/ns1:InsuranceCharges">
								<casdo:InsuranceValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:InsuranceValueAmount>
							</xsl:for-each>
						</cacdo:CVDMethod56CalculationDetails>
					</xsl:for-each>
					<xsl:for-each select="ns3:CustomsCostDate">
						<casdo:CustomsValueDate>
							<xsl:value-of select="string(.)"/>
						</casdo:CustomsValueDate>
					</xsl:for-each>
					<xsl:for-each select="ns3:DTSCurrencyPayment">
						<xsl:variable name="var239_CurrencyRate" select="ns1:CurrencyRate"/>
						<cacdo:CVDCurrencyExchangeDetails>
							<casdo:DocumentBoxId>
								<xsl:value-of select="string(ns1:PositionsNumber)"/>
							</casdo:DocumentBoxId>
							<casdo:CAValueAmount>
								<xsl:attribute name="currencyCode"><xsl:value-of select="string(ns1:CurrencyCode)"/></xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string(ns1:CurrencyAmount)))"/>
							</casdo:CAValueAmount>
							<casdo:ExchangeRate>
								<xsl:attribute name="currencyCode">RUB</xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:for-each select="ns1:CurrencyQuantity">
									<xsl:attribute name="scaleNumber"><xsl:value-of select="string((string-length(string(number(string(.)))) - number('1')))"/></xsl:attribute>
								</xsl:for-each>
								<xsl:variable name="var240_result">
									<xsl:choose>
										<xsl:when test="string(boolean($var239_CurrencyRate)) != 'false'">
											<xsl:for-each select="$var239_CurrencyRate">
												<xsl:value-of select="string(number(string(.)))"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'000'"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:value-of select="string(number($var240_result))"/>
							</casdo:ExchangeRate>
						</cacdo:CVDCurrencyExchangeDetails>
					</xsl:for-each>
					<xsl:for-each select="ns3:AdditionalData">
						<cacdo:CVDAdditionalInformationDetails>
							<xsl:for-each select="ns1:CVDAdditionalInformationKindCode">
								<casdo:CVDAdditionalInformationKindCode>
									<xsl:value-of select="string(.)"/>
								</casdo:CVDAdditionalInformationKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:AdditionalInformation">
								<csdo:DescriptionText>
									<xsl:value-of select="string(.)"/>
								</csdo:DescriptionText>
							</xsl:for-each>
							<xsl:for-each select="ns1:CustomsDocIdDetails">
								<cacdo:CustomsDocIdDetails>
									<csdo:CustomsOfficeCode>
										<xsl:value-of select="string(ns2:CustomsCode)"/>
									</csdo:CustomsOfficeCode>
									<csdo:DocCreationDate>
										<xsl:value-of select="string(ns2:RegistrationDate)"/>
									</csdo:DocCreationDate>
									<casdo:CustomsDocumentId>
										<xsl:value-of select="string(ns2:GTDNumber)"/>
									</casdo:CustomsDocumentId>
									<xsl:for-each select="ns1:Code">
										<casdo:CustomsDocumentOrdinalId>
											<xsl:value-of select="string(.)"/>
										</casdo:CustomsDocumentOrdinalId>
									</xsl:for-each>
								</cacdo:CustomsDocIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns1:DTConsignmentItemOrdinal">
								<casdo:DTConsignmentItemOrdinal>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:DTConsignmentItemOrdinal>
							</xsl:for-each>
						</cacdo:CVDAdditionalInformationDetails>
					</xsl:for-each>
				</cacdo:CVDGoodsItemDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU/ns3:AdditionalData">
				<cacdo:CVDAdditionalInformationDetails>
					<xsl:for-each select="ns1:CVDAdditionalInformationKindCode">
						<casdo:CVDAdditionalInformationKindCode>
							<xsl:value-of select="string(.)"/>
						</casdo:CVDAdditionalInformationKindCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:AdditionalInformation">
						<csdo:DescriptionText>
							<xsl:value-of select="string(.)"/>
						</csdo:DescriptionText>
					</xsl:for-each>
					<xsl:for-each select="ns1:CustomsDocIdDetails">
						<cacdo:CustomsDocIdDetails>
							<csdo:CustomsOfficeCode>
								<xsl:value-of select="string(ns2:CustomsCode)"/>
							</csdo:CustomsOfficeCode>
							<csdo:DocCreationDate>
								<xsl:value-of select="string(ns2:RegistrationDate)"/>
							</csdo:DocCreationDate>
							<casdo:CustomsDocumentId>
								<xsl:value-of select="string(ns2:GTDNumber)"/>
							</casdo:CustomsDocumentId>
							<xsl:for-each select="ns1:Code">
								<casdo:CustomsDocumentOrdinalId>
									<xsl:value-of select="string(.)"/>
								</casdo:CustomsDocumentOrdinalId>
							</xsl:for-each>
						</cacdo:CustomsDocIdDetails>
					</xsl:for-each>
					<xsl:for-each select="ns1:DTConsignmentItemOrdinal">
						<casdo:DTConsignmentItemOrdinal>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:DTConsignmentItemOrdinal>
					</xsl:for-each>
				</cacdo:CVDAdditionalInformationDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_DTSoutCU">
				<xsl:variable name="var241_DTSoutCUFilledPerson" select="ns3:DTSout_CUFilledPerson"/>
				<xsl:variable name="var242_SigningDetails" select="$var241_DTSoutCUFilledPerson/ns4:SigningDetails"/>
				<xsl:variable name="var243_CommunicationDetails" select="$var242_SigningDetails/ns5:CommunicationDetails"/>
				<cacdo:SignatoryPersonV2Details>
					<cacdo:SigningDetails>
						<ccdo:FullNameDetails>
							<csdo:FirstName>
								<xsl:value-of select="substring(string($var242_SigningDetails/ns2:PersonName), '1', '120')"/>
							</csdo:FirstName>
							<xsl:for-each select="$var242_SigningDetails/ns2:PersonMiddleName">
								<csdo:MiddleName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</csdo:MiddleName>
							</xsl:for-each>
							<csdo:LastName>
								<xsl:value-of select="substring(string($var242_SigningDetails/ns2:PersonSurname), '1', '120')"/>
							</csdo:LastName>
						</ccdo:FullNameDetails>
						<xsl:for-each select="$var242_SigningDetails/ns2:PersonPost">
							<csdo:PositionName>
								<xsl:value-of select="substring(string(.), '1', '120')"/>
							</csdo:PositionName>
						</xsl:for-each>
						<xsl:for-each select="$var243_CommunicationDetails/ns2:Phone">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var243_CommunicationDetails/ns2:Fax">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var243_CommunicationDetails/ns2:Telex">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var243_CommunicationDetails/ns2:E_mail">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<casdo:SigningDate>
							<xsl:value-of select="substring(string($var242_SigningDetails/ns5:SigningDate), '1', '10')"/>
						</casdo:SigningDate>
					</cacdo:SigningDetails>
					<xsl:for-each select="$var241_DTSoutCUFilledPerson/ns4:SignatoryPersonIdentityDetails">
						<xsl:variable name="var141_IdentityCardName" select="ns5:IdentityCardName"/>
						<xsl:variable name="var142_resultof_exists" select="boolean($var141_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<xsl:for-each select="ns5:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardCode">
								<csdo:IdentityDocKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var142_resultof_exists) != 'false') or boolean(ns5:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var142_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var141_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var143_FullIdentityCardName" select="ns5:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var143_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var143_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns5:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns5:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns5:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="$var241_DTSoutCUFilledPerson/ns4:QualificationCertificate">
						<casdo:QualificationCertificateId>
							<xsl:value-of select="string(.)"/>
						</casdo:QualificationCertificateId>
					</xsl:for-each>
					<xsl:for-each select="$var241_DTSoutCUFilledPerson/ns4:PowerOfAttorneyDetails">
						<cacdo:PowerOfAttorneyDetails>
							<xsl:for-each select="ns5:DocKindCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns2:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:DocStartDate">
								<csdo:DocStartDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocStartDate>
							</xsl:for-each>
							<xsl:for-each select="ns5:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
						</cacdo:PowerOfAttorneyDetails>
					</xsl:for-each>
				</cacdo:SignatoryPersonV2Details>
			</xsl:for-each>
		</cvd:CustomsValueDeclaration>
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
