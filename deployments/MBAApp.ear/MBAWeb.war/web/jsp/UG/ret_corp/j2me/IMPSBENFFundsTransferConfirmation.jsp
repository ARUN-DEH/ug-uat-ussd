<%@ include file="CommonInclude.jsp" %>
<IMPSBENFFundsTransferConfirmation>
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
											  <Value>Back</Value>
											  <Style></Style>
											  <ScaleFactor>.2</ScaleFactor>
											  <DisplayType>Submit</DisplayType>
											  <ValidationEnabled>False</ValidationEnabled>
							</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>IMPS Beneficiary Transfer</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
										<LogOut>
															<Type>Button</Type>
															<Value>Logout</Value>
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
												<Value>Home</Value>
												<ScaleFactor>.2</ScaleFactor>
												<Style>btnHome</Style>
												<DisplayType>Submit</DisplayType>
												<ValidationEnabled>False</ValidationEnabled>
							</__HOME__>
			</List>
		</ComboList>
	</Combo1>
      
      <Line>
		<Type>LineBreak</Type>
	</Line>


<mba:set var="selectedAccIndex" value="${DEBIT_ACCOUNT}"></mba:set>
<mba:forEach items="${ValueObject1}" var="accountdetails" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedAccIndex eq currentIndex}">
	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Number</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<ACC_NO>
					<Type>Display</Type>
					<Content><mba:out value="${accountdetails.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</ACC_NO>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>LineBreak</Type>
	</Line>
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

<mba:set var="selectedBenfIndex" value="${BENF_NICKNAME}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">
	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<NICK_NAME>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
					<Style>BodytextCol2</Style>
				</NICK_NAME>
			</List>
		</ComboList>
	</Combo3>
	
	<MMID>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.bnfMmid}"/></Content>
	</MMID>
	<MobileNumber>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Content>
	</MobileNumber>
		<BNF_ACCT_NUMBER>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.bnfAcid}</Content>
	</BNF_ACCT_NUMBER>
	<IFSCCode>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.ifscCode}</Content>
	</IFSCCode>
	</mba:when>
	</mba:choose>
	</mba:forEach>

	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AMOUNT>
					<Type>Display</Type>
					<Content><mba:out value="${ENTRY_AMT}" entity="AMOUNT" /></Content>
					<Style>BodytextCol2</Style>
				</AMOUNT>
			</List>
		</ComboList>
	</Combo3>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<REMARKS>
					<Type>Display</Type>
					<Content>${Remarks}</Content>
					<Style>BodytextCol2</Style>
				</REMARKS>
			</List>
		</ComboList>
	</Combo3>
	<Line>
		<Type>LineBreak</Type>
	</Line>
		<mba:authorization/>
		<Line>
		<Type>LineBreak</Type>
	</Line>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
				<BtnIMPSBenfFTConfirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>selectButton</Style>
				</BtnIMPSBenfFTConfirm>
			
		<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>IMPSBENFFundsTransferConfirmation</Content>
		</helpPage>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
</IMPSBENFFundsTransferConfirmation>