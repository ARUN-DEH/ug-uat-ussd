<%@ include file="AB_IncludeImports.jsp"%>
<AB_MyProfileChangeMPin_Start>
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

		<OldPin_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<OldPin_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="MyProfile.Old.PIN"/></Content>
					</OldPin_lbl>
					<OldMPin>
<Size>5</Size>
						<Type>Password</Type>
						<Value><mbaParams:value key="OldMPin"/></Value>
					</OldMPin>
				</List>
			</ComboList>
		</OldPin_div>
				
		<NewPin_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<NewPin_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="MyProfile.New.PIN"/></Content>
					</NewPin_lbl>
					<NewMPin>
<Size>5</Size>
						<Type>Password</Type>
						<Value><mbaParams:value key="NewMPin"/></Value>
					</NewMPin>
				</List>
			</ComboList>
		</NewPin_div>
		
		<ReEnterPin_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<ReEnterPin_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="MyProfile.Re.-.enter.new.PIN"/></Content>
					</ReEnterPin_lbl>
					<ReEnterNewMPin>
<Size>5</Size>
						<Type>Password</Type>
						<Value><mbaParams:value key="ReEnterNewMPin"/></Value>
					</ReEnterNewMPin>
				</List>
			</ComboList>
		</ReEnterPin_div>
		
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>	
		
	<ButtonPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Change>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Change"/></Value>
					<Style>continueButton</Style>
				</Change>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>cancelButton</Style>
				</Cancel>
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
		<Style></Style>
	</Line1>	
	<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_MyProfileChangeMPin_Start>