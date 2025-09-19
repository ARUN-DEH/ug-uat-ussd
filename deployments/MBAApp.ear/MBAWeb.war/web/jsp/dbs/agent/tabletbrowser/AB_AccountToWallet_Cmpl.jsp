<%@ include file="AB_IncludeImports.jsp"%>
<AB_AccountToWallet_Cmpl>
		
	  	<mba:set var="title"><fmt:message key='HomePage.Wallet.Management'/></mba:set>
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
		<Content><fmt:message key="WM.A2W"/></Content>
	</Label>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_Cash_BreadCrumb_Step3.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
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
					<Content><mbaParams:value key="SUCCESS_MESSAGE"/></Content>
				</Completion_Msg1>
			</List>
		</ComboList>
	</Completion_Msg1>		
		
	<Completion_Msg2>
		<Type>StructuredCombo</Type>
		<Style>completionMsgStyle</Style>
		<ComboList>
			<List>
				<Completion_Msg2>
					<Type>Display</Type>
					<Content><fmt:message key="TransactionID"/><mba:out value="${ValueObject1.transactionId}"/></Content>
				</Completion_Msg2>
			</List>
		</ComboList>
	</Completion_Msg2>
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
</AB_AccountToWallet_Cmpl>