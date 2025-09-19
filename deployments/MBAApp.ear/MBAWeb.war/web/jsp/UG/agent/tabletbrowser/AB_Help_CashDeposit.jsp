<%@ include file="AB_IncludeImports.jsp"%>
<AB_Help_CashDeposit>
	<mba:set var="title"><fmt:message key='HomePage.Help'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>	
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="HomePage.Help"/></Content>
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
					<Content><fmt:message key="HomePage.Cash.Deposit"/></Content>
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
		<Style>transactionBar helpTransactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
		<!-- <Question1>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<question>
						<Type>Display</Type>
						<Content>What is Cash Deposit?</Content>
						<Style>helpQuestion</Style>
					</question>
				</List>
			</ComboList>
		</Question1>
				
		<Answer1>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<answer>
						<Type>Display</Type>
						<Content>Help text goes here........Help text goes here........Help text goes here........Help text goes here........</Content>
						<Style>helpAnswer</Style>
					</answer>
				</List>
			</ComboList>
		</Answer1>
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>		
		
		<Question2>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<question>
						<Type>Display</Type>
						<Content>How to perform Cash Deposit?</Content>
						<Style>helpQuestion</Style>
					</question>
				</List>
			</ComboList>
		</Question2>
		
		<Answer2>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<answer>
						<Type>Display</Type>
						<Content>Help text goes here........</Content>
						<Style>helpAnswer</Style>
					</answer>
				</List>
			</ComboList>
		</Answer2> -->
		
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="CashDeposit.Msg"/></Content>
				</Label>
			</List>
		</ComboList>
		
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
					<Ok>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value><fmt:message key="Button.OK"/></Value>
						<Style>continueButton</Style>
					</Ok> 
				</List>
			</ComboList>
		</ButtonPanel>
	<Line2>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line2>	
	<Line2>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line2>
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</AB_Help_CashDeposit>