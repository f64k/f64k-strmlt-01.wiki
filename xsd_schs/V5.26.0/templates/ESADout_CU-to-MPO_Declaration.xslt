<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
	xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:ns0="urn:customs.ru:Information:CustomsDocuments:ESADout_CU:5.24.0" 
	xmlns:ns1="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
	xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
	exclude-result-prefixes="xs ns0 ns1">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_ESADoutCU" select="ns0:ESADout_CU"/>
		<xsl:variable name="var79.1_result">
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var77_result">
					<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
						<xsl:variable name="var75_result">
							<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
								<xsl:variable name="var74_result">
									<xsl:for-each select="$var1_ESADoutCU">
										<xsl:variable name="var73_result">
											<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
												<xsl:variable name="var72_result">
													<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
														<xsl:choose>
															<xsl:when test="string((string(catESAD_cu:PresentedDocumentModeCode) = '02019')) != 'false'">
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
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string((boolean(string($var74_result)) and (string(catESAD_cu:PresentedDocumentModeCode) = '02019'))) != 'false'">
										<xsl:choose>
											<xsl:when test="string(boolean(cat_ru:PrDocumentNumber)) != 'false'">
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
						<xsl:variable name="var76_result" select="boolean(string($var75_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var76_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var78_result" select="boolean(string($var77_result))"/>
				<xsl:choose>
					<xsl:when test="string((string($var78_result) != 'false')) != 'false'">
						<xsl:value-of select="'1'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="''"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:variable name="var80_resultof_any" select="boolean(string($var79.1_result))"/>
		<mpod:MPO_Declaration 
			xmlns:mpod="urn:customs.ru:Information:CustomsDocuments:MPO_Declaration:5.24.0" 
			xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0"  
			xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
			xmlns:mpco="urn:customs.ru:Information:CustomsDocuments:MPOCommon:5.24.0" 
			xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
			<xsl:attribute name="xsi:schemaLocation" namespace="http://www.w3.org/2001/XMLSchema-instance">urn:customs.ru:Information:CustomsDocuments:MPO_Declaration:5.24.0 MPO_Declaration</xsl:attribute>
			<xsl:attribute name="DocumentModeID">1006177E</xsl:attribute>
			<xsl:variable name="var249.1_result">
				<xsl:choose>
					<xsl:when test="string((string((string($var80_resultof_any) != 'false')) != 'false')) != 'false'">
						<xsl:variable name="var158_result">
							<xsl:for-each select="$var1_ESADoutCU">
								<xsl:variable name="var156_result">
									<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
										<xsl:variable name="var154_result">
											<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
												<xsl:variable name="var153_result">
													<xsl:for-each select="$var1_ESADoutCU">
														<xsl:variable name="var152_result">
															<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
																<xsl:variable name="var151_result">
																	<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
																		<xsl:choose>
																			<xsl:when test="string((string(catESAD_cu:PresentedDocumentModeCode) = '02019')) != 'false'">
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
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var152_result))) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string((boolean(string($var153_result)) and (string(catESAD_cu:PresentedDocumentModeCode) = '02019'))) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean(cat_ru:PrDocumentNumber)) != 'false'">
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
										<xsl:variable name="var155_result" select="boolean(string($var154_result))"/>
										<xsl:choose>
											<xsl:when test="string((string($var155_result) != 'false')) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var157_result" select="boolean(string($var156_result))"/>
								<xsl:choose>
									<xsl:when test="string((string($var157_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:value-of select="boolean(string($var158_result))"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="true()"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<xsl:if test="string((string($var249.1_result) != 'false')) != 'false'">
				<xsl:variable name="var248_result">
					<xsl:choose>
						<xsl:when test="string((string((string($var80_resultof_any) != 'false')) != 'false')) != 'false'">
							<xsl:variable name="var236_result">
								<xsl:for-each select="$var1_ESADoutCU">
									<xsl:variable name="var234_result">
										<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
											<xsl:variable name="var232_result">
												<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
													<xsl:variable name="var231_result">
														<xsl:for-each select="$var1_ESADoutCU">
															<xsl:variable name="var230_result">
																<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
																	<xsl:variable name="var229_result">
																		<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
																			<xsl:choose>
																				<xsl:when test="string((string(catESAD_cu:PresentedDocumentModeCode) = '02019')) != 'false'">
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
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var230_result))) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string((boolean(string($var231_result)) and (string(catESAD_cu:PresentedDocumentModeCode) = '02019'))) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean(cat_ru:PrDocumentNumber)) != 'false'">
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
											<xsl:variable name="var233_result" select="boolean(string($var232_result))"/>
											<xsl:choose>
												<xsl:when test="string((string($var233_result) != 'false')) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:variable name="var235_result" select="boolean(string($var234_result))"/>
									<xsl:choose>
										<xsl:when test="string((string($var235_result) != 'false')) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string(boolean(string($var236_result))) != 'false'">
								<xsl:variable name="var247_result">
									<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods/ns0:ESADout_CUPresentedDocument">
										<xsl:variable name="var246_result">
											<xsl:for-each select="$var1_ESADoutCU">
												<xsl:variable name="var244_result">
													<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods">
														<xsl:variable name="var242_result">
															<xsl:for-each select="ns0:ESADout_CUPresentedDocument">
																<xsl:choose>
																	<xsl:when test="string((string(catESAD_cu:PresentedDocumentModeCode) = '02019')) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:variable name="var243_result" select="boolean(string($var242_result))"/>
														<xsl:choose>
															<xsl:when test="string((string($var243_result) != 'false')) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:variable name="var245_result" select="boolean(string($var244_result))"/>
												<xsl:choose>
													<xsl:when test="string((string($var245_result) != 'false')) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:if test="string((boolean(string($var246_result)) and (string(catESAD_cu:PresentedDocumentModeCode) = '02019'))) != 'false'">
											<xsl:for-each select="cat_ru:PrDocumentNumber">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="$var247_result"/>
							</xsl:if>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="'00000000000RU'"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<mpod:MPO_Number>
					<xsl:value-of select="substring($var248_result, number('1'), number('13'))"/>
				</mpod:MPO_Number>
			</xsl:if>
			<mpod:DocSign>
				<xsl:value-of select="string(number('0'))"/>
			</mpod:DocSign>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsigment">
				<xsl:for-each select="catESAD_cu:BorderCustomsOffice[(string(position()) = '1')]">
					<mpod:CustomsCode>
						<xsl:value-of select="string(cat_ru:Code)"/>
					</mpod:CustomsCode>
				</xsl:for-each>
			</xsl:for-each>
			<mpod:CustomsProcedure>
				<xsl:choose>
					<xsl:when test="string(boolean($var1_ESADoutCU)) != 'false'">
						<xsl:for-each select="$var1_ESADoutCU">
							<xsl:value-of select="string(ns0:CustomsProcedure)"/>
						</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'ЭК'"/>
					</xsl:otherwise>
				</xsl:choose>
			</mpod:CustomsProcedure>
			<mpod:individual_flag>0</mpod:individual_flag>
			<xsl:variable name="var5_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:variable name="var3_result">
						<xsl:for-each select="ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(catESAD_cu:TotalInvoiceAmount)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var4_result" select="boolean(string($var3_result))"/>
					<xsl:choose>
						<xsl:when test="string((string($var4_result) != 'false')) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var6_result">
				<xsl:choose>
					<xsl:when test="string(boolean(string($var5_result))) != 'false'">
						<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUMainContractTerms/catESAD_cu:TotalInvoiceAmount">
							<xsl:value-of select="string(number(string(.)))"/>
						</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'0'"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<mpod:TotalCost>
				<xsl:value-of select="string(number($var6_result))"/>
			</mpod:TotalCost>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUMainContractTerms/catESAD_cu:ContractCurrencyCode">
				<mpod:CurrencyCode>
					<xsl:value-of select="string(.)"/>
				</mpod:CurrencyCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsigment/catESAD_cu:DispatchCountryCode">
				<mpod:DepartureCountry>
					<xsl:value-of select="string(.)"/>
				</mpod:DepartureCountry>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsigment/catESAD_cu:DestinationCountryCode">
				<mpod:DestinationCountry>
					<xsl:value-of select="string(.)"/>
				</mpod:DestinationCountry>
			</xsl:for-each>
			<mpod:TotalGrossWeight>
				<xsl:value-of select="string(format-number(sum($var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods/catESAD_cu:GrossWeightQuantity),'#.000000'))"/>
			</mpod:TotalGrossWeight>
			<xsl:variable name="var4_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignee)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:if test="string(not(boolean(string($var4_result)))) != 'false'">
				<mpod:Consignee>
					<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
				</mpod:Consignee>
			</xsl:if>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignee[not(boolean(ns1:EqualIndicator))]">
				<mpod:Consignee>
					<xsl:for-each select="cat_ru:OrganizationName">
						<cat_ru:OrganizationName>
							<xsl:value-of select="string(.)"/>
						</cat_ru:OrganizationName>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:ShortName">
						<cat_ru:ShortName>
							<xsl:value-of select="string(.)"/>
						</cat_ru:ShortName>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:OrganizationLanguage">
						<cat_ru:OrganizationLanguage>
							<xsl:value-of select="string(.)"/>
						</cat_ru:OrganizationLanguage>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:RFOrganizationFeatures">
						<cat_ru:RFOrganizationFeatures>
							<xsl:for-each select="cat_ru:OGRN">
								<cat_ru:OGRN>
									<xsl:value-of select="string(.)"/>
								</cat_ru:OGRN>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:INN">
								<cat_ru:INN>
									<xsl:value-of select="string(.)"/>
								</cat_ru:INN>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:KPP">
								<cat_ru:KPP>
									<xsl:value-of select="string(.)"/>
								</cat_ru:KPP>
							</xsl:for-each>
						</cat_ru:RFOrganizationFeatures>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:RKOrganizationFeatures">
						<cat_ru:RKOrganizationFeatures>
							<xsl:for-each select="cat_ru:BIN">
								<cat_ru:BIN>
									<xsl:value-of select="string(.)"/>
								</cat_ru:BIN>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:IIN">
								<cat_ru:IIN>
									<xsl:value-of select="string(.)"/>
								</cat_ru:IIN>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:ITN">
								<cat_ru:ITN>
									<cat_ru:CategoryCode>
										<xsl:value-of select="string(cat_ru:CategoryCode)"/>
									</cat_ru:CategoryCode>
									<cat_ru:KATOCode>
										<xsl:value-of select="string(cat_ru:KATOCode)"/>
									</cat_ru:KATOCode>
									<xsl:for-each select="cat_ru:RNN">
										<cat_ru:RNN>
											<xsl:value-of select="string(.)"/>
										</cat_ru:RNN>
									</xsl:for-each>
									<xsl:for-each select="cat_ru:ITNReserv">
										<cat_ru:ITNReserv>
											<xsl:value-of select="string(.)"/>
										</cat_ru:ITNReserv>
									</xsl:for-each>
								</cat_ru:ITN>
							</xsl:for-each>
						</cat_ru:RKOrganizationFeatures>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:RBOrganizationFeatures">
						<cat_ru:RBOrganizationFeatures>
							<xsl:for-each select="cat_ru:UNP">
								<cat_ru:UNP>
									<xsl:value-of select="string(.)"/>
								</cat_ru:UNP>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:RBIdentificationNumber">
								<cat_ru:RBIdentificationNumber>
									<xsl:value-of select="string(.)"/>
								</cat_ru:RBIdentificationNumber>
							</xsl:for-each>
						</cat_ru:RBOrganizationFeatures>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:RAOrganizationFeatures">
						<cat_ru:RAOrganizationFeatures>
							<xsl:for-each select="cat_ru:UNN">
								<cat_ru:UNN>
									<xsl:value-of select="string(.)"/>
								</cat_ru:UNN>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:SocialServiceNumber">
								<cat_ru:SocialServiceNumber>
									<xsl:value-of select="string(.)"/>
								</cat_ru:SocialServiceNumber>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:SocialServiceCertificate">
								<cat_ru:SocialServiceCertificate>
									<xsl:value-of select="string(.)"/>
								</cat_ru:SocialServiceCertificate>
							</xsl:for-each>
						</cat_ru:RAOrganizationFeatures>
					</xsl:for-each>
					<xsl:for-each select="cat_ru:KGOrganizationFeatures">
						<cat_ru:KGOrganizationFeatures>
							<xsl:for-each select="cat_ru:KGINN">
								<cat_ru:KGINN>
									<xsl:value-of select="string(.)"/>
								</cat_ru:KGINN>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:KGOKPO">
								<cat_ru:KGOKPO>
									<xsl:value-of select="string(.)"/>
								</cat_ru:KGOKPO>
							</xsl:for-each>
						</cat_ru:KGOrganizationFeatures>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:CountryA2Code">
						<RUScat_ru:CountryA2Code>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:CountryA2Code>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
						<RUScat_ru:BusinessEntityTypeCode>
							<RUScat_ru:UnifiedCode>
								<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
							</RUScat_ru:UnifiedCode>
							<xsl:for-each select="RUScat_ru:CodeListId">
								<RUScat_ru:CodeListId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CodeListId>
							</xsl:for-each>
						</RUScat_ru:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
						<RUScat_ru:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:UITN">
						<RUScat_ru:UITN>
							<RUScat_ru:UITNCode>
								<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
							</RUScat_ru:UITNCode>
							<xsl:for-each select="RUScat_ru:CountryCode">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryCode>
							</xsl:for-each>
						</RUScat_ru:UITN>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:PersonId">
						<RUScat_ru:PersonId>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:PersonId>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:IdentityCard">
						<RUScat_ru:IdentityCard>
							<xsl:for-each select="RUScat_ru:IdentityCardCode">
								<RUScat_ru:IdentityCardCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:IdentityCardName">
								<RUScat_ru:IdentityCardName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardName>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:FullIdentityCardName">
								<RUScat_ru:FullIdentityCardName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:FullIdentityCardName>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:IdentityCardSeries">
								<RUScat_ru:IdentityCardSeries>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardSeries>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:IdentityCardNumber">
								<RUScat_ru:IdentityCardNumber>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardNumber>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:IdentityCardDate">
								<RUScat_ru:IdentityCardDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardDate>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:OrganizationName">
								<RUScat_ru:OrganizationName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:IssuerCode">
								<RUScat_ru:IssuerCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IssuerCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:AuthorityId">
								<RUScat_ru:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:CountryCode">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryCode>
							</xsl:for-each>
						</RUScat_ru:IdentityCard>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
						<RUScat_ru:SubjectAddressDetails>
							<xsl:for-each select="RUScat_ru:AddressKindCode">
								<RUScat_ru:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:PostalCode">
								<RUScat_ru:PostalCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostalCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:CountryCode">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:CounryName">
								<RUScat_ru:CounryName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CounryName>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:Region">
								<RUScat_ru:Region>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Region>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:District">
								<RUScat_ru:District>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:District>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:Town">
								<RUScat_ru:Town>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Town>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:City">
								<RUScat_ru:City>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:City>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:StreetHouse">
								<RUScat_ru:StreetHouse>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:StreetHouse>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:House">
								<RUScat_ru:House>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:House>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:Room">
								<RUScat_ru:Room>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Room>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:AddressText">
								<RUScat_ru:AddressText>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AddressText>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:OKTMO">
								<RUScat_ru:OKTMO>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:OKTMO>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:OKATO">
								<RUScat_ru:OKATO>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:OKATO>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:KLADR">
								<RUScat_ru:KLADR>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:KLADR>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:AOGUID">
								<RUScat_ru:AOGUID>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AOGUID>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:AOID">
								<RUScat_ru:AOID>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AOID>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:TerritoryCode">
								<RUScat_ru:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
								<RUScat_ru:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostOfficeBoxId>
							</xsl:for-each>
						</RUScat_ru:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="RUScat_ru:CommunicationDetails">
						<RUScat_ru:CommunicationDetails>
							<xsl:for-each select="cat_ru:Phone">
								<cat_ru:Phone>
									<xsl:value-of select="string(.)"/>
								</cat_ru:Phone>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:Fax">
								<cat_ru:Fax>
									<xsl:value-of select="string(.)"/>
								</cat_ru:Fax>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:Telex">
								<cat_ru:Telex>
									<xsl:value-of select="string(.)"/>
								</cat_ru:Telex>
							</xsl:for-each>
							<xsl:for-each select="cat_ru:E_mail">
								<cat_ru:E_mail>
									<xsl:value-of select="string(.)"/>
								</cat_ru:E_mail>
							</xsl:for-each>
						</RUScat_ru:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="ns1:ExchangePostOfficeCode">
						<mpco:ExPostalCode>
							<xsl:value-of select="string(.)"/>
						</mpco:ExPostalCode>
					</xsl:for-each>
				</mpod:Consignee>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignee">
				<xsl:variable name="var8_result">
					<xsl:for-each select="ns1:EqualIndicator">
						<xsl:variable name="var6_resultof_cast" select="string(.)"/>
						<xsl:variable name="var7_result" select="not(((normalize-space($var6_resultof_cast) = 'true') or (normalize-space($var6_resultof_cast) = '1')))"/>
						<xsl:choose>
							<xsl:when test="string((string($var7_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var8_result))) != 'false'">
					<mpod:Consignee>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="ns1:ExchangePostOfficeCode">
							<mpco:ExPostalCode>
								<xsl:value-of select="string(.)"/>
							</mpco:ExPostalCode>
						</xsl:for-each>
					</mpod:Consignee>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var9_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var10_ESADoutCUConsignee" select="$var9_ESADoutCUGoodsShipment/ns0:ESADout_CUConsignee"/>
				<xsl:variable name="var20_result">
					<xsl:for-each select="$var10_ESADoutCUConsignee">
						<xsl:variable name="var18_result">
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var16_resultof_cast" select="string(.)"/>
								<xsl:variable name="var17_result" select="(boolean($var10_ESADoutCUConsignee) and ((normalize-space($var16_resultof_cast) = 'true') or (normalize-space($var16_resultof_cast) = '1')))"/>
								<xsl:choose>
									<xsl:when test="string((string($var17_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var19_result" select="boolean(string($var18_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var19_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var20_result))) != 'false'">
					<xsl:variable name="var21_ESADoutCUDeclarant" select="$var9_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant"/>
					<mpod:Consignee>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="$var21_ESADoutCUDeclarant/RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:Consignee>
				</xsl:if>
			</xsl:for-each>
			<xsl:variable name="var22_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:if test="string(not(boolean(string($var22_result)))) != 'false'">
				<mpod:Consignor>
					<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
				</mpod:Consignor>
			</xsl:if>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var23_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var49_result">
					<xsl:for-each select="$var23_ESADoutCUGoodsShipment/ns0:ESADout_CUConsignor">
						<xsl:variable name="var47_result">
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var46_cur" select="."/>
								<xsl:variable name="var44_result">
									<xsl:for-each select="$var23_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant/cat_ru:OrganizationLanguage">
										<xsl:variable name="var42_resultof_cast" select="string($var46_cur)"/>
										<xsl:variable name="var43_result" select="(((normalize-space($var42_resultof_cast) = 'true') or (normalize-space($var42_resultof_cast) = '1')) and not((string(.) = 'RU')))"/>
										<xsl:choose>
											<xsl:when test="string((string($var43_result) != 'false')) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var45_result" select="boolean(string($var44_result))"/>
								<xsl:choose>
									<xsl:when test="string((string($var45_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var48_result" select="boolean(string($var47_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var48_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var49_result))) != 'false'">
					<xsl:variable name="var50_ESADoutCUDeclarant" select="$var23_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant"/>
					<mpod:Consignor>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="$var50_ESADoutCUDeclarant/RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var53_cur" select="."/>
				<xsl:variable name="var51_OrganizationLanguage" select="cat_ru:OrganizationLanguage"/>
				<xsl:variable name="var52_result">
					<xsl:for-each select="$var51_OrganizationLanguage">
						<xsl:choose>
							<xsl:when test="string((not((string(.) = 'RU')) and not(boolean($var53_cur/ns1:EqualIndicator)))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var52_result))) != 'false'">
					<mpod:Consignor>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var51_OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var68_cur" select="."/>
				<xsl:variable name="var54_OrganizationLanguage" select="cat_ru:OrganizationLanguage"/>
				<xsl:variable name="var66_result">
					<xsl:for-each select="$var54_OrganizationLanguage">
						<xsl:variable name="var65_cur" select="."/>
						<xsl:variable name="var63_result">
							<xsl:for-each select="$var68_cur/ns1:EqualIndicator">
								<xsl:variable name="var61_resultof_cast" select="string(.)"/>
								<xsl:variable name="var62_result" select="(not((string($var65_cur) = 'RU')) and not(((normalize-space($var61_resultof_cast) = 'true') or (normalize-space($var61_resultof_cast) = '1'))))"/>
								<xsl:choose>
									<xsl:when test="string((string($var62_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var64_result" select="boolean(string($var63_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var64_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var66_result))) != 'false'">
					<mpod:Consignor>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var54_OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<xsl:variable name="var67_cur" select="."/>
							<xsl:for-each select="RUScat_ru:AddressKindCode">
								<RUScat_ru:SubjectAddressDetails>
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
									<xsl:for-each select="$var67_cur/RUScat_ru:PostalCode">
										<RUScat_ru:PostalCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostalCode>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:CountryCode">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:CountryCode>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:CounryName">
										<RUScat_ru:CounryName>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:CounryName>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:Region">
										<RUScat_ru:Region>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Region>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:District">
										<RUScat_ru:District>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:District>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:Town">
										<RUScat_ru:Town>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Town>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:City">
										<RUScat_ru:City>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:City>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:StreetHouse">
										<RUScat_ru:StreetHouse>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:StreetHouse>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:House">
										<RUScat_ru:House>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:House>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:Room">
										<RUScat_ru:Room>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Room>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:AddressText">
										<RUScat_ru:AddressText>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AddressText>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:OKTMO">
										<RUScat_ru:OKTMO>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:OKTMO>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:OKATO">
										<RUScat_ru:OKATO>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:OKATO>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:KLADR">
										<RUScat_ru:KLADR>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:KLADR>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:AOGUID">
										<RUScat_ru:AOGUID>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AOGUID>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:AOID">
										<RUScat_ru:AOID>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AOID>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:TerritoryCode">
										<RUScat_ru:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="$var67_cur/RUScat_ru:PostOfficeBoxId">
										<RUScat_ru:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostOfficeBoxId>
									</xsl:for-each>
								</RUScat_ru:SubjectAddressDetails>
							</xsl:for-each>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var69_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var79_result">
					<xsl:for-each select="$var69_ESADoutCUGoodsShipment/ns0:ESADout_CUConsignor">
						<xsl:variable name="var77_result">
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var75_resultof_cast" select="string(.)"/>
								<xsl:variable name="var76_result" select="(((normalize-space($var75_resultof_cast) = 'true') or (normalize-space($var75_resultof_cast) = '1')) and not(boolean($var69_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant/cat_ru:OrganizationLanguage)))"/>
								<xsl:choose>
									<xsl:when test="string((string($var76_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var78_result" select="boolean(string($var77_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var78_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var79_result))) != 'false'">
					<mpod:Consignor>
						<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var80_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var106_result">
					<xsl:for-each select="$var80_ESADoutCUGoodsShipment/ns0:ESADout_CUConsignor">
						<xsl:variable name="var104_result">
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var103_cur" select="."/>
								<xsl:variable name="var101_result">
									<xsl:for-each select="$var80_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant/cat_ru:OrganizationLanguage">
										<xsl:variable name="var99_resultof_cast" select="string($var103_cur)"/>
										<xsl:variable name="var100_result" select="(((normalize-space($var99_resultof_cast) = 'true') or (normalize-space($var99_resultof_cast) = '1')) and (string(.) = 'RU'))"/>
										<xsl:choose>
											<xsl:when test="string((string($var100_result) != 'false')) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var102_result" select="boolean(string($var101_result))"/>
								<xsl:choose>
									<xsl:when test="string((string($var102_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var105_result" select="boolean(string($var104_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var105_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var106_result))) != 'false'">
					<mpod:Consignor>
						<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor[(not(boolean(cat_ru:OrganizationLanguage)) and not(boolean(ns1:EqualIndicator)))]">
				<mpod:Consignor>
					<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
				</mpod:Consignor>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var108_cur" select="."/>
				<xsl:variable name="var107_result">
					<xsl:for-each select="cat_ru:OrganizationLanguage">
						<xsl:choose>
							<xsl:when test="string(((string(.) = 'RU') and not(boolean($var108_cur/ns1:EqualIndicator)))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var107_result))) != 'false'">
					<mpod:Consignor>
						<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var113_cur" select="."/>
				<xsl:variable name="var112_result">
					<xsl:for-each select="ns1:EqualIndicator">
						<xsl:variable name="var110_resultof_cast" select="string(.)"/>
						<xsl:variable name="var111_result" select="(not(boolean($var113_cur/cat_ru:OrganizationLanguage)) and not(((normalize-space($var110_resultof_cast) = 'true') or (normalize-space($var110_resultof_cast) = '1'))))"/>
						<xsl:choose>
							<xsl:when test="string((string($var111_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var112_result))) != 'false'">
					<mpod:Consignor>
						<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var126_cur" select="."/>
				<xsl:variable name="var125_result">
					<xsl:for-each select="cat_ru:OrganizationLanguage">
						<xsl:variable name="var124_cur" select="."/>
						<xsl:variable name="var122_result">
							<xsl:for-each select="$var126_cur/ns1:EqualIndicator">
								<xsl:variable name="var120_resultof_cast" select="string(.)"/>
								<xsl:variable name="var121_result" select="((string($var124_cur) = 'RU') and not(((normalize-space($var120_resultof_cast) = 'true') or (normalize-space($var120_resultof_cast) = '1'))))"/>
								<xsl:choose>
									<xsl:when test="string((string($var121_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var123_result" select="boolean(string($var122_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var123_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var125_result))) != 'false'">
					<mpod:Consignor>
						<cat_ru:OrganizationName>не указано</cat_ru:OrganizationName>
					</mpod:Consignor>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var127_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var137_result">
					<xsl:for-each select="$var127_ESADoutCUGoodsShipment/ns0:ESADout_CUConsignor">
						<xsl:variable name="var135_result">
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var133_resultof_cast" select="string(.)"/>
								<xsl:variable name="var134_result" select="(((normalize-space($var133_resultof_cast) = 'true') or (normalize-space($var133_resultof_cast) = '1')) and not(boolean($var127_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant/cat_ru:OrganizationLanguage)))"/>
								<xsl:choose>
									<xsl:when test="string((string($var134_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var136_result" select="boolean(string($var135_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var136_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var137_result))) != 'false'">
					<xsl:variable name="var138_ESADoutCUDeclarant" select="$var127_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant"/>
					<mpod:ConsignorRUS>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="$var138_ESADoutCUDeclarant/RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:ConsignorRUS>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var141_cur" select="."/>
				<xsl:variable name="var139_OrganizationLanguage" select="cat_ru:OrganizationLanguage"/>
				<xsl:variable name="var140_result">
					<xsl:for-each select="$var139_OrganizationLanguage">
						<xsl:choose>
							<xsl:when test="string(((string(.) = 'RU') and not(boolean($var141_cur/ns1:EqualIndicator)))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var140_result))) != 'false'">
					<mpod:ConsignorRUS>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var139_OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:ConsignorRUS>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var142_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var168_result">
					<xsl:for-each select="$var142_ESADoutCUGoodsShipment/ns0:ESADout_CUConsignor">
						<xsl:variable name="var166_result">
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var165_cur" select="."/>
								<xsl:variable name="var163_result">
									<xsl:for-each select="$var142_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant/cat_ru:OrganizationLanguage">
										<xsl:variable name="var161_resultof_cast" select="string($var165_cur)"/>
										<xsl:variable name="var162_result" select="(((normalize-space($var161_resultof_cast) = 'true') or (normalize-space($var161_resultof_cast) = '1')) and (string(.) = 'RU'))"/>
										<xsl:choose>
											<xsl:when test="string((string($var162_result) != 'false')) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var164_result" select="boolean(string($var163_result))"/>
								<xsl:choose>
									<xsl:when test="string((string($var164_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var167_result" select="boolean(string($var166_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var167_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var168_result))) != 'false'">
					<xsl:variable name="var169_ESADoutCUDeclarant" select="$var142_ESADoutCUGoodsShipment/ns0:ESADout_CUDeclarant"/>
					<mpod:ConsignorRUS>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="$var169_ESADoutCUDeclarant/RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:ConsignorRUS>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var170_OrganizationLanguage" select="cat_ru:OrganizationLanguage"/>
				<xsl:if test="string((not(boolean($var170_OrganizationLanguage)) and not(boolean(ns1:EqualIndicator)))) != 'false'">
					<mpod:ConsignorRUS>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var170_OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:ConsignorRUS>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var184_cur" select="."/>
				<xsl:variable name="var171_OrganizationLanguage" select="cat_ru:OrganizationLanguage"/>
				<xsl:variable name="var183_result">
					<xsl:for-each select="$var171_OrganizationLanguage">
						<xsl:variable name="var182_cur" select="."/>
						<xsl:variable name="var180_result">
							<xsl:for-each select="$var184_cur/ns1:EqualIndicator">
								<xsl:variable name="var178_resultof_cast" select="string(.)"/>
								<xsl:variable name="var179_result" select="((string($var182_cur) = 'RU') and not(((normalize-space($var178_resultof_cast) = 'true') or (normalize-space($var178_resultof_cast) = '1'))))"/>
								<xsl:choose>
									<xsl:when test="string((string($var179_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var181_result" select="boolean(string($var180_result))"/>
						<xsl:choose>
							<xsl:when test="string((string($var181_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var183_result))) != 'false'">
					<mpod:ConsignorRUS>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="$var171_OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:ConsignorRUS>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUConsignor">
				<xsl:variable name="var189_cur" select="."/>
				<xsl:variable name="var188_result">
					<xsl:for-each select="ns1:EqualIndicator">
						<xsl:variable name="var186_resultof_cast" select="string(.)"/>
						<xsl:variable name="var187_result" select="(not(boolean($var189_cur/cat_ru:OrganizationLanguage)) and not(((normalize-space($var186_resultof_cast) = 'true') or (normalize-space($var186_resultof_cast) = '1'))))"/>
						<xsl:choose>
							<xsl:when test="string((string($var187_result) != 'false')) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:if test="string(boolean(string($var188_result))) != 'false'">
					<mpod:ConsignorRUS>
						<xsl:for-each select="cat_ru:OrganizationName">
							<cat_ru:OrganizationName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:ShortName">
							<cat_ru:ShortName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:ShortName>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:OrganizationLanguage">
							<cat_ru:OrganizationLanguage>
								<xsl:value-of select="string(.)"/>
							</cat_ru:OrganizationLanguage>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RFOrganizationFeatures">
							<cat_ru:RFOrganizationFeatures>
								<xsl:for-each select="cat_ru:OGRN">
									<cat_ru:OGRN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:OGRN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:INN">
									<cat_ru:INN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:INN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KPP">
									<cat_ru:KPP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KPP>
								</xsl:for-each>
							</cat_ru:RFOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RKOrganizationFeatures">
							<cat_ru:RKOrganizationFeatures>
								<xsl:for-each select="cat_ru:BIN">
									<cat_ru:BIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:BIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:IIN">
									<cat_ru:IIN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:IIN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:ITN">
									<cat_ru:ITN>
										<cat_ru:CategoryCode>
											<xsl:value-of select="string(cat_ru:CategoryCode)"/>
										</cat_ru:CategoryCode>
										<cat_ru:KATOCode>
											<xsl:value-of select="string(cat_ru:KATOCode)"/>
										</cat_ru:KATOCode>
										<xsl:for-each select="cat_ru:RNN">
											<cat_ru:RNN>
												<xsl:value-of select="string(.)"/>
											</cat_ru:RNN>
										</xsl:for-each>
										<xsl:for-each select="cat_ru:ITNReserv">
											<cat_ru:ITNReserv>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ITNReserv>
										</xsl:for-each>
									</cat_ru:ITN>
								</xsl:for-each>
							</cat_ru:RKOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RBOrganizationFeatures">
							<cat_ru:RBOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNP">
									<cat_ru:UNP>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNP>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:RBIdentificationNumber">
									<cat_ru:RBIdentificationNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RBIdentificationNumber>
								</xsl:for-each>
							</cat_ru:RBOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:RAOrganizationFeatures">
							<cat_ru:RAOrganizationFeatures>
								<xsl:for-each select="cat_ru:UNN">
									<cat_ru:UNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:UNN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceNumber">
									<cat_ru:SocialServiceNumber>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceNumber>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:SocialServiceCertificate">
									<cat_ru:SocialServiceCertificate>
										<xsl:value-of select="string(.)"/>
									</cat_ru:SocialServiceCertificate>
								</xsl:for-each>
							</cat_ru:RAOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="cat_ru:KGOrganizationFeatures">
							<cat_ru:KGOrganizationFeatures>
								<xsl:for-each select="cat_ru:KGINN">
									<cat_ru:KGINN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGINN>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:KGOKPO">
									<cat_ru:KGOKPO>
										<xsl:value-of select="string(.)"/>
									</cat_ru:KGOKPO>
								</xsl:for-each>
							</cat_ru:KGOrganizationFeatures>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryA2Code">
							<RUScat_ru:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:CountryA2Code>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode">
							<RUScat_ru:BusinessEntityTypeCode>
								<RUScat_ru:UnifiedCode>
									<xsl:value-of select="string(RUScat_ru:UnifiedCode)"/>
								</RUScat_ru:UnifiedCode>
								<xsl:for-each select="RUScat_ru:CodeListId">
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CodeListId>
								</xsl:for-each>
							</RUScat_ru:BusinessEntityTypeCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:BusinessEntityTypeName">
							<RUScat_ru:BusinessEntityTypeName>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:BusinessEntityTypeName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:UITN">
							<RUScat_ru:UITN>
								<RUScat_ru:UITNCode>
									<xsl:value-of select="string(RUScat_ru:UITNCode)"/>
								</RUScat_ru:UITNCode>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:UITN>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:PersonId">
							<RUScat_ru:PersonId>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:PersonId>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:IdentityCard">
							<RUScat_ru:IdentityCard>
								<xsl:for-each select="RUScat_ru:IdentityCardCode">
									<RUScat_ru:IdentityCardCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardName">
									<RUScat_ru:IdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:FullIdentityCardName">
									<RUScat_ru:FullIdentityCardName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:FullIdentityCardName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardSeries">
									<RUScat_ru:IdentityCardSeries>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardSeries>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardNumber">
									<RUScat_ru:IdentityCardNumber>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardNumber>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IdentityCardDate">
									<RUScat_ru:IdentityCardDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IdentityCardDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:DocValidityDate">
									<RUScat_ru:DocValidityDate>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:DocValidityDate>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OrganizationName">
									<RUScat_ru:OrganizationName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OrganizationName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:IssuerCode">
									<RUScat_ru:IssuerCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:IssuerCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
							</RUScat_ru:IdentityCard>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<RUScat_ru:SubjectAddressDetails>
								<xsl:for-each select="RUScat_ru:AddressKindCode">
									<RUScat_ru:AddressKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressKindCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostalCode">
									<RUScat_ru:PostalCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostalCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CountryCode">
									<RUScat_ru:CountryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:CounryName">
									<RUScat_ru:CounryName>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CounryName>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Region">
									<RUScat_ru:Region>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Region>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:District">
									<RUScat_ru:District>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:District>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Town">
									<RUScat_ru:Town>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Town>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:City">
									<RUScat_ru:City>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:City>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:StreetHouse">
									<RUScat_ru:StreetHouse>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:StreetHouse>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:House">
									<RUScat_ru:House>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:House>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:Room">
									<RUScat_ru:Room>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:Room>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AddressText">
									<RUScat_ru:AddressText>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AddressText>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKTMO">
									<RUScat_ru:OKTMO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKTMO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:OKATO">
									<RUScat_ru:OKATO>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:OKATO>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:KLADR">
									<RUScat_ru:KLADR>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:KLADR>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOGUID">
									<RUScat_ru:AOGUID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOGUID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:AOID">
									<RUScat_ru:AOID>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AOID>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:TerritoryCode">
									<RUScat_ru:TerritoryCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:TerritoryCode>
								</xsl:for-each>
								<xsl:for-each select="RUScat_ru:PostOfficeBoxId">
									<RUScat_ru:PostOfficeBoxId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:PostOfficeBoxId>
								</xsl:for-each>
							</RUScat_ru:SubjectAddressDetails>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CommunicationDetails">
							<RUScat_ru:CommunicationDetails>
								<xsl:for-each select="cat_ru:Phone">
									<cat_ru:Phone>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Phone>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Fax">
									<cat_ru:Fax>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Fax>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:Telex">
									<cat_ru:Telex>
										<xsl:value-of select="string(.)"/>
									</cat_ru:Telex>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:E_mail">
									<cat_ru:E_mail>
										<xsl:value-of select="string(.)"/>
									</cat_ru:E_mail>
								</xsl:for-each>
							</RUScat_ru:CommunicationDetails>
						</xsl:for-each>
					</mpod:ConsignorRUS>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns0:ESADout_CUGoodsShipment/ns0:ESADout_CUGoods/ns0:ESADout_CUPresentedDocument">
				<xsl:variable name="var190_resultof_cast" select="string(catESAD_cu:PresentedDocumentModeCode)"/>
				<xsl:if test="string(((starts-with($var190_resultof_cast, '01') or starts-with($var190_resultof_cast, '04')) or starts-with($var190_resultof_cast, '06'))) != 'false'">
					<xsl:variable name="var191_val" select="."/>
					<xsl:variable name="var192_resultof_MPODecl_DocFilter_dbl">
						<xsl:call-template name="MPODecl_DocFilter_dbl">
							<xsl:with-param name="node" select="$var191_val"/>
						</xsl:call-template>
					</xsl:variable>
					<xsl:if test="string(((normalize-space(string($var192_resultof_MPODecl_DocFilter_dbl)) = 'true') or (normalize-space(string($var192_resultof_MPODecl_DocFilter_dbl)) = '1'))) != 'false'">
						<xsl:variable name="var193_resultof_MPODecl_DocFilter_cnt">
							<xsl:call-template name="MPODecl_DocFilter_cnt">
								<xsl:with-param name="node" select="$var191_val"/>
							</xsl:call-template>
						</xsl:variable>
						<xsl:if test="string(((normalize-space(string($var193_resultof_MPODecl_DocFilter_cnt)) = 'true') or (normalize-space(string($var193_resultof_MPODecl_DocFilter_cnt)) = '1'))) != 'false'">
							<mpod:DocumentInfo>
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
							</mpod:DocumentInfo>
						</xsl:if>
					</xsl:if>
				</xsl:if>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var225_ESADoutCUGoodsShipment" select="ns0:ESADout_CUGoodsShipment"/>
				<xsl:for-each select="$var225_ESADoutCUGoodsShipment/ns0:ESADout_CUGoods">
					<xsl:variable name="var226_LanguageGoods" select="ns0:LanguageGoods"/>
					<xsl:variable name="var227_InvoicedCurrencyCode" select="catESAD_cu:InvoicedCurrencyCode"/>
					<xsl:variable name="var228_InvoicedCost" select="catESAD_cu:InvoicedCost"/>
					<xsl:variable name="var229_GoodsDescription" select="catESAD_cu:GoodsDescription"/>
					<xsl:variable name="var230_GoodsGroupDescription" select="catESAD_cu:GoodsGroupDescription"/>
					<xsl:variable name="var231_resultof_exists" select="boolean($var226_LanguageGoods)"/>
					<xsl:variable name="var232_resultof_exists" select="boolean($var227_InvoicedCurrencyCode)"/>
					<mpod:Goods>
						<mpod:ListNumeric>
							<xsl:value-of select="string(number(string(catESAD_cu:GoodsNumeric)))"/>
						</mpod:ListNumeric>
						<xsl:for-each select="$var229_GoodsDescription">
							<xsl:variable name="var233_result">
								<xsl:for-each select="$var226_LanguageGoods">
									<xsl:choose>
										<xsl:when test="string(((string(.) = 'RU') and (string($var231_resultof_exists) != 'false'))) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string(boolean(string($var233_result))) != 'false'">
								<xsl:call-template name="splitBy">
									<xsl:with-param name="nodeName" select="'GoodDescription'"/>
									<xsl:with-param name="nodeNS" select="'urn:customs.ru:Information:CustomsDocuments:MPO_Declaration:5.24.0'"/>
									<xsl:with-param name="nodePrefix" select="'mpod'"/>
									<xsl:with-param name="text" select="."/>
									<xsl:with-param name="chunkSize" select="'250'"/>
								</xsl:call-template>
							</xsl:if>
						</xsl:for-each>
						<xsl:for-each select="$var229_GoodsDescription[not((string($var231_resultof_exists) != 'false'))]">
							<xsl:call-template name="splitBy">
								<xsl:with-param name="nodeName" select="'GoodDescription'"/>
								<xsl:with-param name="nodeNS" select="'urn:customs.ru:Information:CustomsDocuments:MPO_Declaration:5.24.0'"/>
								<xsl:with-param name="nodePrefix" select="'mpod'"/>
								<xsl:with-param name="text" select="."/>
								<xsl:with-param name="chunkSize" select="'250'"/>
							</xsl:call-template>
						</xsl:for-each>
						<xsl:for-each select="$var226_LanguageGoods">
							<xsl:variable name="var234_resultof_logical_and" select="((string(.) = 'RU') and (string($var231_resultof_exists) != 'false'))"/>
							<xsl:if test="string((not((string($var234_resultof_logical_and) != 'false')) and boolean($var229_GoodsDescription))) != 'false'">
								<xsl:call-template name="splitBy">
									<xsl:with-param name="nodeName" select="'GoodDescriptionForeign'"/>
									<xsl:with-param name="nodeNS" select="'urn:customs.ru:Information:CustomsDocuments:MPO_Declaration:5.24.0'"/>
									<xsl:with-param name="nodePrefix" select="'mpod'"/>
									<xsl:with-param name="text">
										<xsl:if test="string(not((string($var234_resultof_logical_and) != 'false'))) != 'false'">
											<xsl:if test="string(boolean($var229_GoodsDescription)) != 'false'">
												<xsl:variable name="var235_result">
													<xsl:for-each select="$var229_GoodsDescription">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="$var235_result"/>
											</xsl:if>
										</xsl:if>
									</xsl:with-param>
									<xsl:with-param name="chunkSize" select="'250'"/>
								</xsl:call-template>
							</xsl:if>
						</xsl:for-each>
						<xsl:variable name="var237_result">
							<xsl:choose>
								<xsl:when test="string((string($var231_resultof_exists) != 'false')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var229_GoodsDescription)) != 'false'">
											<xsl:variable name="var236_result">
												<xsl:for-each select="$var226_LanguageGoods">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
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
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="true()"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<xsl:if test="string((string($var237_result) != 'false')) != 'false'">
							<mpod:GoodDescriptionForeign>
								<xsl:choose>
									<xsl:when test="string((string($var231_resultof_exists) != 'false')) != 'false'">
										<xsl:choose>
											<xsl:when test="string(boolean($var229_GoodsDescription)) != 'false'">
												<xsl:for-each select="$var226_LanguageGoods[(string(.) = 'RU')]">
													<xsl:value-of select="'не указано'"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'не указано'"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'не указано'"/>
									</xsl:otherwise>
								</xsl:choose>
							</mpod:GoodDescriptionForeign>
						</xsl:if>
						<xsl:for-each select="$var230_GoodsGroupDescription">
							<xsl:variable name="var239_idx" select="position()"/>
							<xsl:for-each select="catESAD_cu:GoodsGroupInformation">
								<xsl:variable name="var238_idx" select="position()"/>
								<xsl:for-each select="catESAD_cu:TradeMark[((string($var239_idx) = '1') and (string($var238_idx) = '1'))]">
									<mpod:TradeMark>
										<xsl:value-of select="string(.)"/>
									</mpod:TradeMark>
								</xsl:for-each>
							</xsl:for-each>
						</xsl:for-each>
						<xsl:for-each select="$var230_GoodsGroupDescription">
							<xsl:variable name="var241_idx" select="position()"/>
							<xsl:for-each select="catESAD_cu:GoodsGroupInformation">
								<xsl:variable name="var240_idx" select="position()"/>
								<xsl:for-each select="catESAD_cu:GoodsMark[((string($var241_idx) = '1') and (string($var240_idx) = '1'))]">
									<mpod:GoodsMark>
										<xsl:value-of select="string(.)"/>
									</mpod:GoodsMark>
								</xsl:for-each>
							</xsl:for-each>
						</xsl:for-each>
						<xsl:for-each select="$var230_GoodsGroupDescription/catESAD_cu:GoodsGroupInformation/catESAD_cu:GoodsModel">
							<mpod:GoodsModel>
								<xsl:value-of select="string(.)"/>
							</mpod:GoodsModel>
						</xsl:for-each>
						<xsl:for-each select="catESAD_cu:NetWeightQuantity">
							<mpod:NetWeight>
								<xsl:value-of select="string(number(string(.)))"/>
							</mpod:NetWeight>
						</xsl:for-each>
						<xsl:for-each select="catESAD_cu:GrossWeightQuantity">
							<mpod:GrossWeight>
								<xsl:value-of select="string(number(string(.)))"/>
							</mpod:GrossWeight>
						</xsl:for-each>
						<xsl:for-each select="catESAD_cu:GoodsTNVEDCode">
							<mpod:TNVEDCode>
								<xsl:value-of select="string(.)"/>
							</mpod:TNVEDCode>
						</xsl:for-each>
						<xsl:variable name="var242_result">
							<xsl:choose>
								<xsl:when test="string(boolean($var228_InvoicedCost)) != 'false'">
									<xsl:for-each select="$var228_InvoicedCost">
										<xsl:value-of select="string(number(string(.)))"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'0'"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<mpod:Cost>
							<xsl:value-of select="string(number($var242_result))"/>
						</mpod:Cost>
						<xsl:variable name="var244_result">
							<xsl:choose>
								<xsl:when test="string((string($var232_resultof_exists) != 'false')) != 'false'">
									<xsl:value-of select="true()"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var243_result">
										<xsl:for-each select="$var225_ESADoutCUGoodsShipment/ns0:ESADout_CUMainContractTerms">
											<xsl:choose>
												<xsl:when test="string(boolean(catESAD_cu:ContractCurrencyCode)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:value-of select="boolean(string($var243_result))"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<mpod:CurrencyCode>
							<xsl:choose>
								<xsl:when test="string((string($var244_result) != 'false')) != 'false'">
									<xsl:choose>
										<xsl:when test="string((string($var232_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var227_InvoicedCurrencyCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:for-each select="$var225_ESADoutCUGoodsShipment/ns0:ESADout_CUMainContractTerms/catESAD_cu:ContractCurrencyCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'AAA'"/>
								</xsl:otherwise>
							</xsl:choose>
						</mpod:CurrencyCode>
						<xsl:for-each select="catESAD_cu:OriginCountryCode">
							<mpod:OriginCountryCode>
								<xsl:value-of select="string(.)"/>
							</mpod:OriginCountryCode>
						</xsl:for-each>
						<xsl:for-each select="ns0:SupplementaryGoodsQuantity">
							<mpod:GoodsQuantity>
								<cat_ru:GoodsQuantity>
									<xsl:value-of select="string(number(string(cat_ru:GoodsQuantity)))"/>
								</cat_ru:GoodsQuantity>
								<xsl:for-each select="cat_ru:MeasureUnitQualifierName">
									<cat_ru:MeasureUnitQualifierName>
										<xsl:value-of select="string(.)"/>
									</cat_ru:MeasureUnitQualifierName>
								</xsl:for-each>
								<xsl:for-each select="cat_ru:MeasureUnitQualifierCode">
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="string(.)"/>
									</cat_ru:MeasureUnitQualifierCode>
								</xsl:for-each>
							</mpod:GoodsQuantity>
						</xsl:for-each>
						<xsl:for-each select="catESAD_cu:IPObjectRegistryNum">
							<mpod:IPObjectRegistryNum>
								<catESAD_cu:DocumentModeCode>
									<xsl:value-of select="string(catESAD_cu:DocumentModeCode)"/>
								</catESAD_cu:DocumentModeCode>
								<xsl:for-each select="catESAD_cu:CountryCode">
									<catESAD_cu:CountryCode>
										<xsl:value-of select="string(.)"/>
									</catESAD_cu:CountryCode>
								</xsl:for-each>
								<catESAD_cu:IPORegistryNumber>
									<xsl:value-of select="string(catESAD_cu:IPORegistryNumber)"/>
								</catESAD_cu:IPORegistryNumber>
							</mpod:IPObjectRegistryNum>
						</xsl:for-each>
					</mpod:Goods>
				</xsl:for-each>
			</xsl:for-each>
		</mpod:MPO_Declaration>
	</xsl:template>
	<xsl:template name="MPODecl_DocFilter_dbl">
		<xsl:param name="node"/>
		<xsl:choose>
			<xsl:when test="not($node=preceding::*[local-name()='ESADout_CUPresentedDocument'])">
				<xsl:value-of select="true()"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="false()"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="MPODecl_DocFilter_cnt">
		<xsl:param name="node"/>
		<xsl:variable name="cnt">
			<xsl:choose>
				<xsl:when test="not($node=preceding::*[local-name()='ESADout_CUPresentedDocument'])">
					<xsl:value-of select="count(preceding::*[local-name()='ESADout_CUPresentedDocument'][(starts-with(*[local-name()='PresentedDocumentModeCode'],'01') or starts-with(*[local-name()='PresentedDocumentModeCode'],'04') or starts-with(*[local-name()='PresentedDocumentModeCode'],'06'))][not(.=preceding::*[local-name()='ESADout_CUPresentedDocument'])])"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="100"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<!--xsl:value-of select="$cnt"/-->
		<xsl:choose>
			<xsl:when test="$cnt &lt; 9">
				<xsl:value-of select="true()"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="false()"/>
			</xsl:otherwise>
		</xsl:choose>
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
	<!--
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
	-->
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
