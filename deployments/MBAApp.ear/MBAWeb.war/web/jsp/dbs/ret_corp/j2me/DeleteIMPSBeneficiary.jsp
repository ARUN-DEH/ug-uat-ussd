<%@ include file="CommonInclude.jsp" %>
<DeleteIMPSBeneficiary>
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
					<Content>Delete IMPS Beneficiary</Content>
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


<mba:set var="selectedBenfIndex" value="${IMPS_BENF}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<NICKNAME>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
					<Style>BodytextCol2</Style>
				</NICKNAME>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Linebreak</Type>
	</Line>
	<Line>
		<Type>Linebreak</Type>
	</Line>
	<mba:choose>
<mba:when test="${not empty(impsBeneficiary.bnfMmid)}">
	<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<MMID_MOBILENO>
						<Type>Display</Type>
						<Content>MMID &amp; Mobile No. of Beneficiary</Content>
						<Style>Bodytext</Style>
					</MMID_MOBILENO>
				</List>
				
			</ComboList>
		</Combo3>

<Line>
		<Type>Linebreak</Type>
	</Line>
<Line>
		<Type>Linebreak</Type>
	</Line>
<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>MMID</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<MMID>
						<Type>Display</Type>
						<Content><mba:out value="${impsBeneficiary.bnfMmid}"/></Content>
						<Style>BodytextCol2</Style>
					</MMID>
				</List>
			</ComboList>
		</Combo3>
<Line>
		<Type>Linebreak</Type>
	</Line>
<Line>
		<Type>Linebreak</Type>
	</Line>

<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Mobile No.</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<MOBILE_NO>
						<Type>Display</Type>
						<Content><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Content>
						<Style>BodytextCol2</Style>
					</MOBILE_NO>
				</List>
			</ComboList>
		</Combo3>
		
		<Line>
				<Type>Linebreak</Type>
			</Line>
			<Line>
		<Type>Linebreak</Type>
	</Line>
			</mba:when>
			</mba:choose>
		<mba:choose>
<mba:when test="${not empty(impsBeneficiary.bnfAcid)}">	
			<Combo3>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign1</Style>
					<ComboList>
						<List>
							<ACCNO_IFSC>
								<Type>Display</Type>
								<Content>Account No. &amp; IFSC of Beneficiary</Content>
								<Style>Bodytext</Style>
							</ACCNO_IFSC>
						</List>
						
					</ComboList>
		</Combo3>

<Line>
		<Type>Linebreak</Type>
	</Line>
<Line>
		<Type>Linebreak</Type>
	</Line>

<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Account No.</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<CREDIT_ACCOUNT>
						<Type>Display</Type>
						<Content><mba:out value="${impsBeneficiary.bnfAcid}" entity="ACCOUNTID"/></Content>
						<Style>BodytextCol2</Style>
					</CREDIT_ACCOUNT>
				</List>
			</ComboList>
		</Combo3>
	
<Line>
		<Type>Linebreak</Type>
	</Line>
<Line>
		<Type>Linebreak</Type>
	</Line>
<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>IFSC</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<IFSC_CODE>
						<Type>Display</Type>
						<Content><mba:out value="${impsBeneficiary.ifscCode}"/></Content>
						<Style>BodytextCol2</Style>
					</IFSC_CODE>
				</List>
			</ComboList>
		</Combo3>
		
		</mba:when>
		</mba:choose>
		<NICK_NAME>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
	</NICK_NAME>
		<BENF_ID>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.bnfid}</Content>
	</BENF_ID>
	<DB_TS>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.dbTs}</Content>
	</DB_TS>
	</mba:when>
	</mba:choose>
	</mba:forEach>

	<Line>
		<Type>LineBreak</Type>
	</Line>
		<Line>
		<Type>LineBreak</Type>
	</Line>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			<List>
				<BtnDelImpsBenf>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Delete</Value>
					<Style>SelectButton</Style>
				</BtnDelImpsBenf>
			</List>
		</ComboList>
	</ButtonCombo>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
	<helpPage>
				      			<Type>HiddenDisplay</Type>
				      			<Content>DeleteIMPSBeneficiary</Content>
		</helpPage>
</DeleteIMPSBeneficiary>