<%@ include file="CommonInclude.jsp" %>
<ChangeCreditCardlimit_Confirm>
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
					<Content>Change Credit Card Limit</Content>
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
      <Content>ChangeCreditCardlimit_Confirm</Content>
     </helpPage>
	
	<Combo2>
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
				<CARDNODISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="CARD_NO" object="cache" entity="CREDITCARDNO"/></Content>
					<Style>BodytextCol2</Style>
				</CARDNODISPLAY>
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
							<Content>New Limit</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					<List>
						<NEWLIMITDISPLAY>
							<Type>Display</Type>
							<Content><mba:out name="NEWLIMIT" object="cache" entity="AMOUNT" /></Content>
							
							<Style>BodytextCol2</Style>
						</NEWLIMITDISPLAY>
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
						<Content>Remarks</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<REMARK>
						<Type>Display</Type>
						<Content><mba:out name="REMARKS" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</REMARK>
				</List>
			</ComboList>
	</Combo4>

	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	 	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_OFFLINE']}" />
	
	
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
     
        <linebreak>
     	 			<Type>LineBreak</Type>
	</linebreak>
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
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
	
</ChangeCreditCardlimit_Confirm>