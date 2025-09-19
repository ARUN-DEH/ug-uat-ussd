<%@ include file="CommonInclude.jsp" %>
<ViewCounterpartyList>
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
				<BackBtn>
					<Type>Button</Type>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</BackBtn>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Manage Beneficiary</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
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
					<Value></Value>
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
	
	<Combo2>
		<Type>Combo</Type>
		<ComboList>
		
	<List>
				<HomeOtherBank>
									<Type>Button</Type>
									<DisplayType>Submit</DisplayType>
								<Style>RequestTabsMain</Style>
									<Value>Home/Other Bank</Value>
									<BtnValue>Other Bank</BtnValue>
									<ValidationEnabled>False</ValidationEnabled>
				</HomeOtherBank>
	</List>
			
			<List>
				<IMPS>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Style>RequestTabs</Style>
					<Value>IMPS</Value>
					<BtnValue>IMPS</BtnValue>
					<ValidationEnabled>False</ValidationEnabled>
				</IMPS>
			</List>
		</ComboList>
	</Combo2>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	 <Line>
		<Type>LineBreak</Type>
	</Line>

	<Header>
		<Type>Display</Type>
		<Content>Search Beneficiary</Content>
		<Style>Bodytext</Style>
	</Header>
	
 	<line7>
		<Type>LineBreak</Type>
	</line7>
	
	<NickName>
		<Type>Text</Type>
		<Title>Beneficiary Nick Name</Title>
		<Value></Value>
		<Size>25</Size>
		<Style>Bodytext</Style>
	</NickName>
	
	<line7>
		<Type>LineBreak</Type>
	</line7>
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>SearchBeneficiary</Content>
	     </helpPage>
	
	
	
	<SearchBenf>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Search</BtnValue>
		<Value>Search</Value>
		<Style>selectButton</Style>
		<ValidationEnabled>False</ValidationEnabled>
	</SearchBenf>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Header>
		<Type>Display</Type>
		<Content>List of Beneficiaries' Nick Names</Content>
		<Style>Bodytext</Style>
	</Header>
	
	<line8>
		<Type>LineBreak</Type>
	</line8>
	<BNF_NAME>

<Type>Display</Type>

<Content>Beneficiary Nick name</Content>

</BNF_NAME>
	
	<BENF_NICK_NAMES>
	<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<BillerHeader>
		<Type>THeader</Type>
			<Column1>
				<Style>counterPartyColumn1</Style>
				<BNF_ID_ARRAY>
					<Type>Display</Type>
					<Content></Content>
				</BNF_ID_ARRAY>
			</Column1>
			<Column2>
				<Style>counterPartyColumn2</Style>
				<BNF_NAME>
					<Type>Display</Type>
					<Content></Content>
				</BNF_NAME>
			</Column2>
			</BillerHeader>
		
		 <mba:forEach items="${ValueObject4}" var="benfList" varStatus="position">
		
		<BNNIFICIARYS_DATA>
				<Column1>
					<Style>counterPartyColumn1</Style>
					<BNF_ID_ARRAY>
					<Type>RadioButton</Type>
							<DisplayStyle>C</DisplayStyle>
						<Options>
							<Option>
							<Value>${benfList.beneficiaryId}</Value>
							<Checked><mba:if test="${position.index==0}">1</mba:if></Checked>
                            </Option>
						</Options>
						</BNF_ID_ARRAY>
				</Column1>
				<Column2>
				<Style>counterPartyColumn2</Style>
					<BNF_NAME>
					<Type>Display</Type>
						<Content><mba:out value="${benfList.beneficiaryNickName}"/></Content>
						</BNF_NAME>
				</Column2>
		
		</BNNIFICIARYS_DATA>
		</mba:forEach>
		</BENF_NICK_NAMES>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
		<ButtonCombo>
   <Type>Combo</Type>
   <ComboList>
	
    <List>
		<DeleteCP>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Delete</Value>
			<BtnValue>Delete</BtnValue>
	     	<Style>SelectButton</Style>
		</DeleteCP>
	</List>
	
	<List>
		<EditCP>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Edit</Value>
			<BtnValue>Edit</BtnValue>
	    	 <Style>SelectButton</Style>
		</EditCP>
	</List>
  </ComboList>
</ButtonCombo>
	
	<BNFID>
		<Type>HiddenDisplay</Type>
		<Content>${benfList.beneficiaryId}</Content>
	</BNFID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</ViewCounterpartyList>		
		
		