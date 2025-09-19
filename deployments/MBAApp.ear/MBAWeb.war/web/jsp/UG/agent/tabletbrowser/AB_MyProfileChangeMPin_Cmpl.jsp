<%@ include file="AB_IncludeImports.jsp"%>
<AB_MyProfileChangeMPin_Cmpl>
		<mba:set var="title"><fmt:message key='HomePage.My.Profile'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>		
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="MyProfile.Change.My.Pin"/></Content>
	</Label>	
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>  
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumb viewStyleBreadCrumb</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumbTableDiv viewStyleBreadCrumbTableDiv</Style>
	</SampleDivStart>
	
	<HeaderPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="MyProfile.Change.My.Pin"/></Content>
				</Label>
			</List>
		</ComboList>
	</HeaderPanel>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar changePinTransactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
<Completion_Msg1>
		<Type>StructuredCombo</Type>
		<Style>completionMsgStyle</Style>
		<ComboList>
			<List>
				<Step3>
					<Type>Image</Type>
					<ImgSrc>check32.png</ImgSrc>
				</Step3>
				<Completion_Msg1>
					<Type>Display</Type>
					<Content><mbaParams:value key="TRAN_MESSAGE"/></Content>
				</Completion_Msg1>
			</List>
		</ComboList>
	</Completion_Msg1>		
		
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>
	<ButtonPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Ok>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.OK"/></Value>
					<Style>continueButton</Style>
				</Ok>
			</List>
		</ComboList>
	</ButtonPanel>
	
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<mba:mbparam/>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_MyProfileChangeMPin_Cmpl>