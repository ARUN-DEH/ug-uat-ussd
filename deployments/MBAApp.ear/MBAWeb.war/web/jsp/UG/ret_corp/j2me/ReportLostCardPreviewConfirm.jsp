<%@ include file="CommonInclude.jsp" %>
<ReportLostCardPreviewConfirm>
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
					<Content>Report Lost Card</Content>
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
      <Content>ReportLostCardPreviewConfirm</Content>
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
				<V_CARDNO>
					<Type>Display</Type>
					<Content><mba:out value="${CREDIT_CARD_VO[CARDNO].accId}" entity="CREDITCARDNO" /></Content>
					<Style>BodytextCol2</Style>
				</V_CARDNO>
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
						<Content>Remarks</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<V_REMARK>
						<Type>Display</Type>
						<Content><mba:out name="REMARKS" object="cache" /></Content>						
						<Style>BodytextCol2</Style>
					</V_REMARK>
				</List>
			</ComboList>
	</Combo3>

	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	
	<mba:if test="${LCR_ONLINE=='Y'}">	
	<SubmitOnlineRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Submit online</BtnValue>	
		<Value>Submit online</Value>		
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</SubmitOnlineRq>
    </mba:if>
    
    <linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
     <mba:if test="${LCR_OFFLINE=='Y'}">	
	 	<SubmitOFFlineRq>
	 		<Type>Button</Type>
	 		<DisplayType>Submit</DisplayType>
	 		<BtnValue>Submit to RM</BtnValue>	
	 		<Value>Submit to RM</Value> 		
	 		<ValidationEnabled>True</ValidationEnabled>
	 		<Style>SelectButton</Style>
	 	</SubmitOFFlineRq>
     </mba:if>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
	
</ReportLostCardPreviewConfirm>