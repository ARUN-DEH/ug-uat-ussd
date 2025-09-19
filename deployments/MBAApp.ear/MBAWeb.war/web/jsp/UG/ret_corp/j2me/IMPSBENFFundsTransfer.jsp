<%@ include file="CommonInclude.jsp" %>
<IMPSBENFFundsTransfer>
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
            <Type>LineBreak</Type>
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
<mba:favorite/>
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
	<line7>
		<Type>LineBreak</Type>
	</line7>



	<mba:choose>
			<mba:when test="${empty(ValueObject3)}">
			<Text>
				<Type>CenterDisplay</Type>
				<Content>No IMPS Beneficiaries registered</Content>
			</Text>
		</mba:when>

		<mba:otherwise>
			
		<DEBIT_ACCOUNT>
		<Type>Options</Type>
		<Title>Account Number</Title>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
		<Options>
		
		<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			<Option>
						
				       	    <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
							<Value><mba:out value="${position.index}"/></Value>
						
						</Option>
						</mba:forEach>
		</Options>
	</DEBIT_ACCOUNT> 

	<linebreak>
	  <Type>LineBreak</Type>
	 </linebreak>
	 
		<BENF_NICKNAME>
		<Type>Options</Type>
		<Title>Nick Name</Title>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
		<Options>
		
		<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
			<Option>
						
				       	    <Content><mba:out value="${impsBeneficiary.benNickName}" /></Content>
							<Value><mba:out value="${position.index}"/></Value>
						
						</Option>
						</mba:forEach>
		</Options>
	</BENF_NICKNAME>

          
	<linebreak>
	  <Type>LineBreak</Type>
	 </linebreak>
	 
	 <ENTRY_AMT>
		<Type>Number</Type>
		<Title>Amount  INR</Title>		
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>DecimalField</Style>
	</ENTRY_AMT>
	<linebreak>
	  <Type>LineBreak</Type>
	 </linebreak>
	 
	 <Remarks>
		<Type>Text</Type>
		<Title>Remarks</Title>		
		<Size>25</Size>
		<Rqd></Rqd>
		<Style>BodyText</Style>
	</Remarks>
	<linebreak>
	  <Type>LineBreak</Type>
	 </linebreak>
		<BtnIMPSBenfFT>
					<Type>Button</Type> 
					<DisplayType>Submit</DisplayType> 
					<Value>Continue</Value>
					<Style>selectButton</Style> 
				</BtnIMPSBenfFT>
	

	
	  </mba:otherwise>
      </mba:choose>
      <helpPage>
      			<Type>HiddenDisplay</Type>
      			<Content>IMPSBENFFundsTransfer</Content>
		</helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
		
</IMPSBENFFundsTransfer>