<%@ include file="CommonInclude.jsp" %>
<EditIMPSBeneficiaryPreview>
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
					<Content>Edit IMPS Beneficiary</Content>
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
	
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${NICK_NAME}</Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	
	
	<mba:choose>
	<mba:when test="${not empty(MMID)}">
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
				<Text>
					<Type>Display</Type>
					<Content>MMID &amp; Mobile Number of Beneficiary</Content>
					<Style>Bodytext</Style>
				</Text>
			
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>MMID</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${MMID}</Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile Number</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${MOBILE_NO}</Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	</mba:when>

</mba:choose>



	<mba:choose>

	<mba:when test="${not empty(CREDIT_ACCOUNT)}">
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
				<Text>
					<Type>Display</Type>
					<Content>Account Number &amp; IFSC of Beneficiary</Content>
					<Style>Bodytext</Style>
				</Text>
			
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Number</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${CREDIT_ACCOUNT}" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>IFSC</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${IFSC_CODE}</Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	</mba:when>

</mba:choose>
	<mba:authorization/>

	<BtnEditIMPSBenfConfirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</BtnEditIMPSBenfConfirm>
<helpPage>
	      			<Type>HiddenDisplay</Type>
	      			<Content>EditIMPSBeneficiaryPreview</Content>
		</helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</EditIMPSBeneficiaryPreview>
