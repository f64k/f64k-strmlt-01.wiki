<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:customs.ru:Information:CustomsDocuments:AKTS_History:5.15.0" 
	exclude-result-prefixes="xs ns0">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<akts:AKTS xmlns:akts="urn:customs.ru:Information:CustomsDocuments:AKTS:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0">
			<xsl:attribute name="DocumentModeID">1061004E</xsl:attribute>
			<xsl:for-each select="ns0:AKTS_History/ns0:ValidationHeader">
				<xsl:variable name="var1_ValidationResult" select="ns0:ValidationResult"/>
				<xsl:variable name="var2_resultof_cast" select="string(ns0:DocumentsChangedFlag)"/>
				<akts:HeaderInfo>
					<akts:EDOC_GUID>
						<xsl:value-of select="string(ns0:EDOC_GUID)"/>
					</akts:EDOC_GUID>
					<xsl:for-each select="ns0:GTDID">
						<akts:GTDNumber>
							<xsl:for-each select="ns0:CustomsCode">
								<cat_ru:CustomsCode>
									<xsl:value-of select="substring(string(.), '1', '8')"/>
								</cat_ru:CustomsCode>
							</xsl:for-each>
							<cat_ru:RegistrationDate>
								<xsl:value-of select="substring(string(ns0:RegistrationDate), '1', '10')"/>
							</cat_ru:RegistrationDate>
							<xsl:for-each select="ns0:GTDNumber">
								<cat_ru:GTDNumber>
									<xsl:value-of select="substring(string(.), '1', '7')"/>
								</cat_ru:GTDNumber>
							</xsl:for-each>
						</akts:GTDNumber>
					</xsl:for-each>
					<akts:P_EDOC_ID>
						<xsl:value-of select="string(ns0:DT_GUID)"/>
					</akts:P_EDOC_ID>
					<akts:Version>
						<xsl:value-of select="string(number(substring(string(floor(number(string(ns0:VERSION)))), '1', '3')))"/>
					</akts:Version>
					<akts:DateTime>
						<xsl:value-of select="string(ns0:ValidationDate)"/>
					</akts:DateTime>
					<xsl:for-each select="ns0:Inspector_LNP">
						<akts:LNP>
							<xsl:value-of select="substring(string(.), '1', '4')"/>
						</akts:LNP>
					</xsl:for-each>
					<xsl:for-each select="ns0:ConsigneePCATEGORY[(string(position()) = '1')]">
						<akts:ConsigneeCategory>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</akts:ConsigneeCategory>
					</xsl:for-each>
					<akts:Score>
						<xsl:value-of select="string(floor(sum($var1_ValidationResult/ns0:CorrectedErrorLevel)))"/>
					</akts:Score>
					<xsl:for-each select="ns0:InspectorComment">
						<xsl:variable name="var1_resultof_cast" select="string(.)"/>
						<xsl:variable name="var2_result">
							<xsl:choose>
								<xsl:when test="string((string(string-length($var1_resultof_cast)) &gt; '1')) != 'false'">
									<xsl:value-of select="$var1_resultof_cast"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'-'"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<akts:Note>
							<xsl:value-of select="substring($var2_result, '1', '250')"/>
						</akts:Note>
					</xsl:for-each>
					<akts:ChangeFlag>
						<xsl:value-of select="string(((normalize-space($var2_resultof_cast) = 'true') or (normalize-space($var2_resultof_cast) = '1')))"/>
					</akts:ChangeFlag>
					<akts:Result>
						<xsl:value-of select="substring(string(ns0:RESULTAKTS), '1', '2')"/>
					</akts:Result>
					<xsl:for-each select="ns0:POSTCONTRL">
						<xsl:variable name="var3_resultof_cast" select="string(.)"/>
						<akts:PostControlFlag>
							<xsl:value-of select="string(((normalize-space($var3_resultof_cast) = 'true') or (normalize-space($var3_resultof_cast) = '1')))"/>
						</akts:PostControlFlag>
					</xsl:for-each>
					<xsl:for-each select="$var1_ValidationResult">
						<akts:Message>
							<akts:MSG_GUID>
								<xsl:value-of select="string(ns0:ErrorGuid)"/>
							</akts:MSG_GUID>
							<xsl:for-each select="ns0:MCODE">
								<akts:MessageCode>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:MessageCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:ANNOTATION">
								<akts:SchemeAnnotation>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:SchemeAnnotation>
							</xsl:for-each>
							<xsl:for-each select="ns0:FULL_XPATH">
								<akts:FullXPath>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:FullXPath>
							</xsl:for-each>
							<xsl:for-each select="ns0:TemplatedFullMessage">
								<akts:FullMesage>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:FullMesage>
							</xsl:for-each>
							<xsl:for-each select="ns0:MSHORT">
								<akts:ShortlMesage>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:ShortlMesage>
							</xsl:for-each>
							<xsl:for-each select="ns0:PASSED">
								<akts:Passed>
									<xsl:value-of select="string(number(substring(string(.), '1', '1')))"/>
								</akts:Passed>
							</xsl:for-each>
							<xsl:for-each select="ns0:StrCollectionItemNumber">
								<akts:GoodsNum>
									<xsl:value-of select="substring(string(.), '1', '5')"/>
								</akts:GoodsNum>
							</xsl:for-each>
							<xsl:for-each select="ns0:ErrorName">
								<akts:VerificationError>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:VerificationError>
							</xsl:for-each>
							<xsl:for-each select="ns0:TagObject">
								<xsl:variable name="var4_resultof_cast" select="string(ns0:CanIgnoreIfCommented)"/>
								<akts:NotesFlag>
									<xsl:value-of select="string(((normalize-space($var4_resultof_cast) = 'true') or (normalize-space($var4_resultof_cast) = '1')))"/>
								</akts:NotesFlag>
							</xsl:for-each>
							<xsl:for-each select="ns0:CATEGORIES">
								<akts:Categories>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</akts:Categories>
							</xsl:for-each>
							<akts:Code>
								<xsl:value-of select="string(number(substring(string(floor(number(string(ns0:MSECTION_INT)))), '1', '3')))"/>
							</akts:Code>
							<akts:CorrectedErrorLevel>
								<xsl:value-of select="string(number(substring(string(floor(number(string(ns0:CorrectedErrorLevel)))), '1', '1')))"/>
							</akts:CorrectedErrorLevel>
							<xsl:for-each select="ns0:ValidationMultidata">
								<akts:Field>
									<xsl:for-each select="ns0:PATH_GUID">
										<akts:PathGUID>
											<xsl:value-of select="substring(string(.), '1', '36')"/>
										</akts:PathGUID>
									</xsl:for-each>
									<xsl:for-each select="ns0:D_EDOC_ID">
										<akts:D_EDOC_ID>
											<xsl:value-of select="substring(string(.), '1', '36')"/>
										</akts:D_EDOC_ID>
									</xsl:for-each>
									<xsl:for-each select="ns0:FULL_XPATH">
										<akts:FullXPath>
											<xsl:value-of select="substring(string(.), '1', '4000')"/>
										</akts:FullXPath>
									</xsl:for-each>
									<xsl:for-each select="ns0:ANNOTATION">
										<akts:SchemeAnnotation>
											<xsl:value-of select="substring(string(.), '1', '250')"/>
										</akts:SchemeAnnotation>
									</xsl:for-each>
								</akts:Field>
							</xsl:for-each>
						</akts:Message>
					</xsl:for-each>
				</akts:HeaderInfo>
			</xsl:for-each>
		</akts:AKTS>
	</xsl:template>
</xsl:stylesheet>
