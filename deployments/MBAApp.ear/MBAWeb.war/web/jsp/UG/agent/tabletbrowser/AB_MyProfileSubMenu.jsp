<%@ include file="AB_IncludeImports.jsp"%>
<AB_MyProfileSubMenu>
		<mba:set var="title"><fmt:message key='HomePage.My.Profile'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRowSubMenu</Style>
	</SampleDivStart>
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>	
	 <MyProfile_1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu1Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_MyProfileChangeMPin</mba:url>
					<Content><fmt:message key="MyProfile.Change.My.Pin"/></Content>
					<Style>changePinSubMenuStyle</Style>
				</UserMgmtSubMenu1Button>
			</List>
			<List>
				<CustomerRegText2>
					<Type>Display</Type>
					<Content><fmt:message key="MyProfile.Change.My.Pin.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CustomerRegText2>
			</List>
		</ComboList>
	</MyProfile_1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	
	

	
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart> 
	 <MyProfile_3>
		<Type>Combo</Type>
		<Style>menuPanelsSubMenu</Style>
		<ComboList>
			<List>
				<UserMgmtSubMenu3Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_MyProfile_ViewMyProfile</mba:url>
					<Content><fmt:message key="MyProfile.View.My.Profile"/></Content>
					<Style>viewProfileSubMenuStyle</Style>
				</UserMgmtSubMenu3Button>
			</List>
			<List>
				<CashDepositText32>
					<Type>Display</Type>
					<Content><fmt:message key="MyProfile.View.My.Profile.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText32>
			</List>
		</ComboList>
	</MyProfile_3>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	 
	<Line2>
	<Type>DIVEnd</Type>
	<Value>Line2</Value>
	</Line2>
	<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_MyProfileSubMenu>