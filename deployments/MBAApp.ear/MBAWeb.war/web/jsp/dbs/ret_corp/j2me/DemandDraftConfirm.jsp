<%@ include file="CommonInclude.jsp" %>
<DemandDraftConfirm>
	<%@ include file="CommonHeader.jsp" %>
	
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
					<BtnValue>Back</BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Request Demand Draft</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue>Logout</BtnValue>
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
					<BtnValue>Home</BtnValue>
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
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>DemandDraftConfirm</Content>
	     </helpPage>
	
	<c:set var="acc"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_NO']}" />
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<ACCNO>
					<Type>Display</Type>
					<Content><mba:out value="${acc}" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</ACCNO>
			</List>
		</ComboList>
	</Combo1>

	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Beneficiary Name</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<BNAME>
						<Type>Display</Type>
						<Content><mba:out name="BENIF_NAME" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</BNAME>
				</List>
			</ComboList>
	</Combo2>

	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Payable at</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<CITY>
						<Type>Display</Type>
						<Content><mba:out name="CITY" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</CITY>
				</List>
			</ComboList>
	</Combo3>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo4>
			<Type>Combo</Type>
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
						<Content><mba:out name="AMOUNT" object="cache" entity="AMOUNT" /></Content>
						
						<Style>BodytextCol2</Style>
					</AMOUNT>
				</List>
			</ComboList>
	</Combo4>

	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo5>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Branch</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<BRANCH>
					<Type>Display</Type>
					<Content><mba:out name="BRANCH" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</BRANCH>
			</List>
		</ComboList>
	</Combo5>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_OFFLINE']}" />
	<c:if test="${online=='Y'}">	
	<SubmitOnline>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit online</Value>
		<BtnValue>Submit online</BtnValue>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</SubmitOnline>
         </c:if>
         <linebreak>
	 			<Type>LineBreak</Type>
	</linebreak>
	
         <c:if test="${offline=='Y'}">	
	 	<SubmitOFFline>
	 		<Type>Button</Type>
	 		<DisplayType>Submit</DisplayType>
	 		<Value>Submit to RM</Value>
	 		<BtnValue>Submit to RM</BtnValue>
	 		<ValidationEnabled>True</ValidationEnabled>
	 		<Style>SelectButton</Style>
	 	</SubmitOFFline>
         </c:if>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
</DemandDraftConfirm>