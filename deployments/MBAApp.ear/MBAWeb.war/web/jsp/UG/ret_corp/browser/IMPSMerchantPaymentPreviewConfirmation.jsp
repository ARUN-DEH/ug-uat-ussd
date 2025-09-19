<%@ include file="CommonInclude.jsp" %>
<IMPSMerchantPaymentPreviewConfirmation>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>IMPS Merchant Payment</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			<mba:Help/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
      
      <helpPage>
      <Type>HiddenDisplay</Type>
      <Content>IMPSMerchantPaymentPreviewConfirmation</Content>
     </helpPage>
      
      
      
      <Line>
		<Type>LineBreak</Type>
	</Line>





<mba:set var="selectedAccIndex" value="${DEBIT_ACCOUNT}"></mba:set>
<mba:forEach items="${ValueObject1}" var="accountdetails" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedAccIndex eq currentIndex}">
	<Combo3>
		<Type>StructuredCombo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Number</Content>
					<Style>SCBodytextCol1</Style>
				</Text>
			</List>
			<List>
				<ACC_NO>
					<Type>Display</Type>
					<Content><mba:out value="${accountdetails.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>SCBodytextCol2</Style>
				</ACC_NO>
			</List>
		</ComboList>
	</Combo3>
	<USER_ACCOUNT>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${accountdetails.accountNumber}"/></Content>
	</USER_ACCOUNT>
	<INIT_BRANCH_CODE>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${accountdetails.accountBranchCode}"/></Content>
	</INIT_BRANCH_CODE>
		<CP_CRN_CODE>
		<Type>HiddenDisplay</Type>
		<Content>${accountdetails.currencyCode}</Content>
	</CP_CRN_CODE>
	</mba:when>
	</mba:choose>
	</mba:forEach>

<Line>
		<Type>LineBreak</Type>
	</Line>

	
	
	<Combo3>
			<Type>StructuredCombo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Merchant MMID</Content>
						<Style>SCBodytextCol1</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						
						 <Content><mba:out name="MMID" object="cache" /></Content>
						<Style>SCBodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>

<Line>
		<Type>LineBreak</Type>
	</Line>


<Combo3>
			<Type>StructuredCombo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Merchant Mobile No.</Content>
						<Style>SCBodytextCol1</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						
		                <Content><mba:out name="MobileNumber" object="cache" /></Content>
		 				<Style>SCBodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>

<Line>
		<Type>LineBreak</Type>
	</Line>

	
<Combo3>
			<Type>StructuredCombo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Amount INR</Content>
						<Style>SCBodytextCol1</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						
						  <Content><mba:out name="ENTRY_AMT" object="cache" /></Content>
						<Style>SCBodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>
	
	
	
		<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Combo3>
			<Type>StructuredCombo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Reference</Content>
						<Style>SCBodytextCol1</Style>
					</Text>
				</List>
				<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
				<List>
					<Text>
						<Type>Display</Type>
						
						  <Content><mba:out name="REFERENCE" object="cache" /></Content>
						<Style>SCBodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
		</Combo3>
	
	
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	


<Line>
		<Type>LineBreak</Type>
	</Line>
<mba:authorization/>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
				<ButtonCombo>
   <Type>Combo</Type>
   <ComboList>
    <List>
		<SubmitIMPSMerchantPayment>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Submit</Value>
			<BtnValue>Submit</BtnValue>
	     	<Style>SelectButton</Style>
		</SubmitIMPSMerchantPayment>
	</List>
  </ComboList>
</ButtonCombo>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>

</IMPSMerchantPaymentPreviewConfirmation>