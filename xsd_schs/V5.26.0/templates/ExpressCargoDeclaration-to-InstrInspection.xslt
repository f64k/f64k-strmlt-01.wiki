<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
	xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0"
	xmlns:catESAD_ru="urn:customs.ru:RUCommonAggregateTypes:5.24.0" 
	xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
	xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0"
	xmlns:ecd="urn:customs.ru:Information:CustomsDocuments:ExpressCargoDeclaration:5.24.0"
	exclude-result-prefixes="xs ecd RUDECLcat msxsl">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <xsl:param name="_DocumentID"/>
  <xsl:param name="_CustomsCode"/>
  <xsl:param name="_CurrentDate"/>
  <xsl:param name="_CurrentTime"/>
  <xsl:param name="_UserInfo"/>
  <xsl:param name="_WayBillID"/>
	<xsl:template match="/">
		<InstrInspection xmlns="urn:customs.ru:Information:CustomsDocuments:InstrInspection:5.24.0">
			<xsl:attribute name="DocumentModeID">1006093E</xsl:attribute>
			<cat_ru:DocumentID>
				<xsl:value-of select="$_DocumentID"/>
			</cat_ru:DocumentID>
			<InspectionDate>
				<xsl:value-of select="$_CurrentDate"/>
			</InspectionDate>
			<FormSign>
				<xsl:value-of select="'0'"/>
			</FormSign>
			<ShortFormSign>
				<xsl:value-of select="string(((normalize-space('false') = 'true') or (normalize-space('false') = '1')))"/>
			</ShortFormSign>
			<InstrInfo>
				<InstrDate>
					<xsl:value-of select="$_CurrentDate"/>
				</InstrDate>
				<InstrTime>
					<xsl:value-of select="$_CurrentTime"/>
				</InstrTime>
				<Customs>
					<cat_ru:Code>
						<xsl:value-of select="$_CustomsCode"/>
					</cat_ru:Code>
				</Customs>
			</InstrInfo>
			<xsl:apply-templates select="ecd:ExpressCargoDeclaration/ecd:GoodsShipment/ecd:HouseShipment[ecd:WayBillID=$_WayBillID]"/>
		</InstrInspection>
	</xsl:template>
	<xsl:template match="ecd:HouseShipment" xmlns="urn:customs.ru:Information:CustomsDocuments:InstrInspection:5.24.0">
		<xsl:variable name="var2_result">
			<xsl:choose>
				<xsl:when test="string((string(../../ecd:DeclarationKindCode) = 'ЭК')) != 'false'">
					<xsl:value-of select="'1'"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="''"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:if test="string(boolean(string($var2_result))) != 'false'">
			<Declarant>
				<xsl:for-each select="ecd:ConsignorDetails/*[local-name() != 'SubjectBranch' and local-name() != 'EqualIndicator' and local-name() != 'ExchangePostOfficeCode' and local-name() != 'SubjectAdditionalCode']">
					<xsl:choose>
						<xsl:when test="local-name() = 'AEORegistryIdDetails'">
							<AEORegistryIdDetails>
								<xsl:copy-of select="./*"/>
							</AEORegistryIdDetails>
						</xsl:when>
						<xsl:otherwise>
							<xsl:copy-of select="."/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</Declarant>
		</xsl:if>
		<xsl:variable name="var7_result">
			<xsl:choose>
				<xsl:when test="string((string(../../ecd:DeclarationKindCode) = 'ИМ')) != 'false'">
					<xsl:value-of select="'1'"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="''"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:if test="string(boolean(string($var7_result))) != 'false'">
			<xsl:variable name="var8_ConsigneeDetails" select="ecd:ConsigneeDetails"/>
			<Declarant>
				<xsl:for-each select="$var8_ConsigneeDetails/*[local-name() != 'SubjectBranch' and local-name() != 'EqualIndicator' and local-name() != 'ExchangePostOfficeCode' and local-name() != 'SubjectAdditionalCode']">
					<xsl:choose>
						<xsl:when test="local-name() = 'AEORegistryIdDetails'">
							<AEORegistryIdDetails>
								<xsl:copy-of select="./*"/>
							</AEORegistryIdDetails>
						</xsl:when>
						<xsl:otherwise>
							<xsl:copy-of select="."/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</Declarant>
		</xsl:if>
		<xsl:for-each select=".">
			<xsl:variable name="var10_ConsignorDetails" select="ecd:ConsignorDetails"/>
			<Consignor>
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:OrganizationName">
					<cat_ru:OrganizationName>
						<xsl:value-of select="string(.)"/>
					</cat_ru:OrganizationName>
				</xsl:for-each>
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:ShortName">
					<cat_ru:ShortName>
						<xsl:value-of select="string(.)"/>
					</cat_ru:ShortName>
				</xsl:for-each>
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:OrganizationLanguage">
					<cat_ru:OrganizationLanguage>
						<xsl:value-of select="string(.)"/>
					</cat_ru:OrganizationLanguage>
				</xsl:for-each>
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:RFOrganizationFeatures">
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
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:RKOrganizationFeatures">
					<xsl:variable name="var13_cur" select="."/>
					<xsl:variable name="var11_IIN" select="cat_ru:IIN"/>
					<cat_ru:RKOrganizationFeatures>
						<xsl:for-each select="cat_ru:BIN">
							<cat_ru:BIN>
								<xsl:value-of select="string(.)"/>
							</cat_ru:BIN>
						</xsl:for-each>
						<xsl:for-each select="$var11_IIN">
							<cat_ru:IIN>
								<xsl:value-of select="string(.)"/>
							</cat_ru:IIN>
						</xsl:for-each>
						<xsl:for-each select="$var11_IIN">
							<xsl:variable name="var12_ITN" select="$var13_cur/cat_ru:ITN"/>
							<cat_ru:ITN>
								<xsl:for-each select="$var12_ITN">
									<cat_ru:CategoryCode>
										<xsl:value-of select="string(cat_ru:CategoryCode)"/>
									</cat_ru:CategoryCode>
								</xsl:for-each>
								<xsl:for-each select="$var12_ITN">
									<cat_ru:KATOCode>
										<xsl:value-of select="string(cat_ru:KATOCode)"/>
									</cat_ru:KATOCode>
								</xsl:for-each>
								<xsl:for-each select="$var12_ITN/cat_ru:RNN">
									<cat_ru:RNN>
										<xsl:value-of select="string(.)"/>
									</cat_ru:RNN>
								</xsl:for-each>
								<xsl:for-each select="$var12_ITN/cat_ru:ITNReserv">
									<cat_ru:ITNReserv>
										<xsl:value-of select="string(.)"/>
									</cat_ru:ITNReserv>
								</xsl:for-each>
							</cat_ru:ITN>
						</xsl:for-each>
					</cat_ru:RKOrganizationFeatures>
				</xsl:for-each>
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:RBOrganizationFeatures">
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
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:RAOrganizationFeatures">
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
				<xsl:for-each select="$var10_ConsignorDetails/cat_ru:KGOrganizationFeatures">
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
				<xsl:for-each select="$var10_ConsignorDetails/RUScat_ru:SubjectAddressDetails[(string(position()) = '1')]">
					<cat_ru:Address>
						<xsl:for-each select="RUScat_ru:PostalCode">
							<cat_ru:PostalCode>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PostalCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CountryCode">
							<cat_ru:CountryCode>
								<xsl:value-of select="string(.)"/>
							</cat_ru:CountryCode>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:CounryName">
							<cat_ru:CounryName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:CounryName>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:Region">
							<cat_ru:Region>
								<xsl:value-of select="substring(string(.), '1', '50')"/>
							</cat_ru:Region>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:City">
							<cat_ru:City>
								<xsl:value-of select="substring(string(.), '1', '35')"/>
							</cat_ru:City>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:StreetHouse">
							<cat_ru:StreetHouse>
								<xsl:value-of select="substring(string(.), '1', '50')"/>
							</cat_ru:StreetHouse>
						</xsl:for-each>
						<xsl:for-each select="RUScat_ru:TerritoryCode">
							<cat_ru:TerritoryCode>
								<xsl:value-of select="string(.)"/>
							</cat_ru:TerritoryCode>
						</xsl:for-each>
					</cat_ru:Address>
				</xsl:for-each>
				<xsl:for-each select="$var10_ConsignorDetails/RUScat_ru:CommunicationDetails">
					<cat_ru:Contact>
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
					</cat_ru:Contact>
				</xsl:for-each>
			</Consignor>
		</xsl:for-each>
		<xsl:for-each select=".">
			<xsl:variable name="var16_cur" select="."/>
			<xsl:variable name="var14_ConsigneeDetails" select="ecd:ConsigneeDetails"/>
			<Consignee>
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:OrganizationName">
					<cat_ru:OrganizationName>
						<xsl:value-of select="string(.)"/>
					</cat_ru:OrganizationName>
				</xsl:for-each>
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:ShortName">
					<cat_ru:ShortName>
						<xsl:value-of select="string(.)"/>
					</cat_ru:ShortName>
				</xsl:for-each>
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:OrganizationLanguage">
					<cat_ru:OrganizationLanguage>
						<xsl:value-of select="string(.)"/>
					</cat_ru:OrganizationLanguage>
				</xsl:for-each>
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:RFOrganizationFeatures">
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
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:RKOrganizationFeatures">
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
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:RBOrganizationFeatures">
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
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:RAOrganizationFeatures">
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
				<xsl:for-each select="$var14_ConsigneeDetails/cat_ru:KGOrganizationFeatures">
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
				<xsl:for-each select="$var14_ConsigneeDetails/RUScat_ru:SubjectAddressDetails">
					<xsl:variable name="var15_result">
						<xsl:for-each select="$var16_cur/ecd:ConsignorDetails/RUScat_ru:SubjectAddressDetails">
							<xsl:choose>
								<xsl:when test="string((string(position()) = '1')) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(boolean(string($var15_result))) != 'false'">
						<cat_ru:Address>
							<xsl:for-each select="RUScat_ru:PostalCode">
								<cat_ru:PostalCode>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PostalCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:CountryCode">
								<cat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</cat_ru:CountryCode>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:CounryName">
								<cat_ru:CounryName>
									<xsl:value-of select="string(.)"/>
								</cat_ru:CounryName>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:Region">
								<cat_ru:Region>
									<xsl:value-of select="substring(string(.), '1', '50')"/>
								</cat_ru:Region>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:City">
								<cat_ru:City>
									<xsl:value-of select="substring(string(.), '1', '35')"/>
								</cat_ru:City>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:StreetHouse">
								<cat_ru:StreetHouse>
									<xsl:value-of select="substring(string(.), '1', '50')"/>
								</cat_ru:StreetHouse>
							</xsl:for-each>
							<xsl:for-each select="RUScat_ru:TerritoryCode">
								<cat_ru:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</cat_ru:TerritoryCode>
							</xsl:for-each>
						</cat_ru:Address>
					</xsl:if>
				</xsl:for-each>
				<xsl:for-each select="$var14_ConsigneeDetails/RUScat_ru:CommunicationDetails">
					<cat_ru:Contact>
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
					</cat_ru:Contact>
				</xsl:for-each>
			</Consignee>
		</xsl:for-each>
		<InspectionObject>
			<ObjectType>
				<xsl:value-of select="string(number('2'))"/>
			</ObjectType>
			<xsl:for-each select=".">
				<xsl:for-each select="ecd:ConsignorDetails/RUScat_ru:SubjectAddressDetails">
					<xsl:variable name="var17_resultof_equal" select="(string(position()) = '1')"/>
					<xsl:if test="string(((string($var17_resultof_equal) != 'false') and boolean(RUScat_ru:CountryCode))) != 'false'">
						<ConsigCountryCode>
							<xsl:if test="string((string($var17_resultof_equal) != 'false')) != 'false'">
								<xsl:for-each select="RUScat_ru:CountryCode">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</ConsigCountryCode>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
			<xsl:for-each select=".">
				<xsl:for-each select="ecd:ConsignorDetails/RUScat_ru:SubjectAddressDetails">
					<xsl:variable name="var18_resultof_equal" select="(string(position()) = '1')"/>
					<xsl:if test="string(((string($var18_resultof_equal) != 'false') and boolean(RUScat_ru:CounryName))) != 'false'">
						<ConsigCountryName>
							<xsl:if test="string((string($var18_resultof_equal) != 'false')) != 'false'">
								<xsl:for-each select="RUScat_ru:CounryName">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</ConsigCountryName>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
			<InspCustCode>
				<xsl:value-of select="$_CustomsCode"/>
			</InspCustCode>
			<xsl:for-each select=".">
				<xsl:for-each select="ecd:ConsigneeDetails/RUScat_ru:SubjectAddressDetails">
					<xsl:variable name="var19_resultof_equal" select="(string(position()) = '1')"/>
					<xsl:if test="string(((string($var19_resultof_equal) != 'false') and boolean(RUScat_ru:CountryCode))) != 'false'">
						<DelivCountryCode>
							<xsl:if test="string((string($var19_resultof_equal) != 'false')) != 'false'">
								<xsl:for-each select="RUScat_ru:CountryCode">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</DelivCountryCode>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
			<xsl:for-each select=".">
				<xsl:for-each select="ecd:ConsigneeDetails/RUScat_ru:SubjectAddressDetails">
					<xsl:variable name="var20_resultof_equal" select="(string(position()) = '1')"/>
					<xsl:if test="string(((string($var20_resultof_equal) != 'false') and boolean(RUScat_ru:CounryName))) != 'false'">
						<DelivCountryName>
							<xsl:if test="string((string($var20_resultof_equal) != 'false')) != 'false'">
								<xsl:for-each select="RUScat_ru:CounryName">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</DelivCountryName>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
			<xsl:for-each select=".">
				<xsl:variable name="var21_TransportDocumentDetails" select="ecd:TransportDocumentDetails"/>
				<InspDocuments>
					<xsl:for-each select="$var21_TransportDocumentDetails/cat_ru:PrDocumentName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="$var21_TransportDocumentDetails/cat_ru:PrDocumentNumber">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="$var21_TransportDocumentDetails/cat_ru:PrDocumentDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="$var21_TransportDocumentDetails/ecd:DocKindCode">
						<PresentedDocumentModeCode>
							<xsl:value-of select="string(.)"/>
						</PresentedDocumentModeCode>
					</xsl:for-each>
				</InspDocuments>
			</xsl:for-each>
			<xsl:for-each select=".">
				<xsl:for-each select="ecd:GoodsItemDetails">
					<InspGoods>
						<GoodsNumeric>
							<xsl:value-of select="string(position())"/>
						</GoodsNumeric>
						<DTGoods>
							<xsl:value-of select="string(number(string(ecd:GoodsNumeric)))"/>
						</DTGoods>
						<xsl:for-each select="ecd:GoodsDescription">
							<GoodsDescription>
								<xsl:value-of select="string(.)"/>
							</GoodsDescription>
						</xsl:for-each>
						<xsl:for-each select="ecd:PresentedDocDetails">
							<BillDoc>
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
								<xsl:for-each select="RUDECLcat:DocKindCode">
									<PresentedDocumentModeCode>
										<xsl:value-of select="string(.)"/>
									</PresentedDocumentModeCode>
								</xsl:for-each>
							</BillDoc>
						</xsl:for-each>
						<xsl:for-each select="ecd:GrossWeightQuantity">
							<GrossWeightQuantity>
								<xsl:value-of select="string(number(string(cat_ru:GoodsQuantity)))"/>
							</GrossWeightQuantity>
						</xsl:for-each>
						<xsl:for-each select="ecd:NetWeightQuantity">
							<NetWeightQuantity>
								<xsl:value-of select="string(number(string(cat_ru:GoodsQuantity)))"/>
							</NetWeightQuantity>
						</xsl:for-each>
					</InspGoods>
				</xsl:for-each>
			</xsl:for-each>
			<xsl:for-each select=".">
				<GrossWeightQuantity>
					<xsl:value-of select="string(number(string(ecd:UnifiedGrossWeightQuantity/cat_ru:GoodsQuantity)))"/>
				</GrossWeightQuantity>
			</xsl:for-each>
		</InspectionObject>
		<DTNumber>
			<ReestrNum>
				<xsl:for-each select=".">
					<ReestrNumber>
						<xsl:value-of select="string(number(string(ecd:ObjectOrdinal)))"/>
					</ReestrNumber>
				</xsl:for-each>
				<xsl:for-each select="ecd:HouseWaybillDetails/cat_ru:PrDocumentNumber">
					<HouseWaybill>
						<xsl:value-of select="string(.)"/>
					</HouseWaybill>
				</xsl:for-each>
			</ReestrNum>
		</DTNumber>
	</xsl:template>
</xsl:stylesheet>
