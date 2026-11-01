<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
	xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
	xmlns:dco="urn:customs.ru:Information:CustomsDocuments:DecisionClassGoodOut:5.24.0" 
	xmlns:dcg="urn:customs.ru:Information:CustomsDocuments:DecisionClassGood:5.24.0" 
	exclude-result-prefixes="dcg">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>

	<xsl:template match="dcg:DecisionClassGood">
		<dco:DecisionClassGoodOut DocumentModeID="1006279E">
			<dco:DCGOType>0</dco:DCGOType>
			<xsl:apply-templates select="dcg:TNVEDCode" mode="copyDCG2DCO"/>
			<xsl:apply-templates select="dcg:Mark" mode="copyDCG2DCO"/>
			<dco:ReasonCode>
				<xsl:value-of select="dcg:DecisionClass/dcg:ReasonCode"/>
			</dco:ReasonCode>
			<xsl:for-each select="dcg:DecisionClass">
				<dco:DecisionClass>
					<xsl:apply-templates select="dcg:InterpretationRulesCode" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:InterpretationRules" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:ReasonDesc" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:DepartmentalControl" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:CustomsControl" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:InspectionType" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:InspectionDetails" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:ActCustomsDetails" mode="copyDCG2DCO"/>
				</dco:DecisionClass>
			</xsl:for-each>
			<dco:Customs>
				<xsl:apply-templates select="dcg:Customs/*" mode="copyDCG2DCO"/>
			</dco:Customs>
			<xsl:for-each select="dcg:Declarant">
				<dco:Declarant>
					<xsl:copy-of select="*[local-name() != 'SeparateDivision']"/>
					<xsl:for-each select="*[local-name() = 'SeparateDivision']">
						<dco:SeparateDivision>
							<xsl:copy-of select="*"/>
						</dco:SeparateDivision>
					</xsl:for-each>
				</dco:Declarant>
			</xsl:for-each>
			<xsl:if test="dcg:RegistrationNumber">
				<dco:RegistrationNumber>
					<xsl:apply-templates select="dcg:RegistrationNumber/*" mode="copyDCG2DCO"/>
				</dco:RegistrationNumber>
			</xsl:if>
			<xsl:for-each select="dcg:Goods">
				<dco:Goods>
					<xsl:apply-templates select="dcg:GoodDescription" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:GoodsClassificationCode" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:AdditionalInformation" mode="copyDCG2DCO"/>
					<xsl:apply-templates select="dcg:GoodsInformation" mode="copyDCG2DCO"/>
					<xsl:for-each select="dcg:DTList">
						<dco:DTList>
							<xsl:apply-templates select="dcg:RecNum" mode="copyDCG2DCO"/>
							<xsl:apply-templates select="dcg:DTKind" mode="copyDCG2DCO"/>
							<xsl:apply-templates select="dcg:DTNum" mode="copyDCG2DCO"/>
							<xsl:apply-templates select="dcg:ProcedureID" mode="copyDCG2DCO"/>
							<xsl:for-each select="dcg:Numeric_TNVEDCode">
								<dco:Numeric_TNVEDCode>
									<xsl:apply-templates select="dcg:ListNumeric" mode="copyDCG2DCO"/>
									<xsl:apply-templates select="dcg:ObjectOrdinal" mode="copyDCG2DCO"/>
									<xsl:apply-templates select="dcg:GoodsNumeric" mode="copyDCG2DCO"/>
									<xsl:apply-templates select="dcg:TNVEDCode" mode="copyDCG2DCO"/>
									<xsl:apply-templates select="dcg:GoodDescription" mode="copyDCG2DCO"/>
									<xsl:apply-templates select="dcg:IsPartialGood" mode="copyDCG2DCO"/>
								</dco:Numeric_TNVEDCode>
							</xsl:for-each>
						</dco:DTList>
					</xsl:for-each>
				</dco:Goods>
			</xsl:for-each>
			<xsl:apply-templates select="dcg:PersonSignature" mode="copyDCG2DCO"/>
			<xsl:apply-templates select="dcg:Person" mode="copyDCG2DCO"/>
			<xsl:for-each select="dcg:DecisionClass/dcg:ExpertDecision">
				<dco:ExpertDecision>
					<xsl:copy-of select="*[local-name() != 'ExpertOrganization']"/>
					<xsl:apply-templates select="*[local-name() = 'ExpertOrganization']" mode="copyDCG2DCO"/>
				</dco:ExpertDecision>
			</xsl:for-each>
			<xsl:apply-templates select="dcg:AddList" mode="copyDCG2DCO"/>
			<xsl:apply-templates select="dcg:ApplicationCount" mode="copyDCG2DCO"/>
			<xsl:if test="dcg:PreviousDecision">
				<dco:PreviousDecision>
					<xsl:apply-templates select="dcg:PreviousDecision/*" mode="copyDCG2DCO"/>
				</dco:PreviousDecision>
			</xsl:if>
			<xsl:for-each select="dcg:OtherRegistrationNumber">
				<dco:OtherRegistrationNumber>
					<xsl:apply-templates select="*" mode="copyDCG2DCO"/>
				</dco:OtherRegistrationNumber>
			</xsl:for-each>
			<xsl:for-each select="dcg:Application">
				<dco:Application>
					<xsl:apply-templates select="*" mode="copyDCG2DCO"/>
				</dco:Application>
			</xsl:for-each>
		</dco:DecisionClassGoodOut>
	</xsl:template>
	<xsl:template match="dcg:*" mode="copyDCG2DCO">
		<xsl:element name="dco:{local-name()}">
			<xsl:apply-templates select="@*|node()" mode="copy"/>
		</xsl:element>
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