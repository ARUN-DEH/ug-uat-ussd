<%@ include file="CommonInclude.jsp" %>
<DeLinkCreditCardConfirm>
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
					<Content>De-Link Credit Card</Content>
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
      <Content>DeLinkCreditCardConfirm</Content>
     </helpPage>
	
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Card No.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<CARDNO>
					<Type>Display</Type>
						<Content><mba:out name="CARD_NO" object="cache" entity="CREDITCARDNO"/></Content>
					<Style>BodytextCol2</Style>
				</CARDNO>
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
						<Content>Remarks</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<REMARKS>
						<Type>Display</Type>
						<Content><mba:out name="REMARKS" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</REMARKS>
				</List>
			</ComboList>
	</Combo2>

	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	 	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_OFFLINE']}" />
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
	
</DeLinkCreditCardConfirm>