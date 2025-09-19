<%@ include file="AB_IncludeImports.jsp"%>
<AB_Wallet_BreadCrumb_Step1>

<MCon_Ads name="ContextBasedAd_1" height="25" width="100"></MCon_Ads>

	<WALLET_BREADCRUMB_STEP1>
		<WALLET>
		<Type>Combo</Type>
		<Style></Style>
			<ComboList>
				<List>
					<step1num1>
						<Type>Display</Type>
						<Content><fmt:message key="TRANSACTION.DETAILS"/></Content>
						<Style>numberClass</Style>
					</step1num1>
					<line1step1>
						<Type>Display</Type>
						<Content>.</Content>
						<Style>lineClass</Style>			
					</line1step1>
					<step1num2>
						<Type>Display</Type>
						<Content><fmt:message key="CONFIRMATION"/></Content>
						<Style>numberClass</Style>
					</step1num2>
					<line2step1>
						<Type>Display</Type>
						<Content>.</Content>
						<Style>lineClass</Style>			
					</line2step1>
					<step1num3>
						<Type>Display</Type>
						<Content><fmt:message key="COMPLETION"/></Content>
						<Style>numberClass</Style>
					</step1num3>
				</List>
			</ComboList>
		</WALLET>
	</WALLET_BREADCRUMB_STEP1>
</AB_Wallet_BreadCrumb_Step1>
