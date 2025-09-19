<%@ include file="CommonInclude.jsp" %>
<FixedDeposit_BreakConfirm>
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
					<Content>Break Fixed deposit</Content>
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
      
      <Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Deposit account</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AccountDisplay>
					<Type>Display</Type>
					<Content><mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</AccountDisplay>
			</List>
		</ComboList>
	</Combo1>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>FixedDeposit_BreakConfirm</Content>
	     </helpPage>
	
	<Combo2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Amount to be broken</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<AmountDisplay>
						<Type>Display</Type>
						<Content><mba:out name="AMOUNT" object="cache" entity="AMOUNT" /></Content>
						
						<Style>BodytextCol2</Style>
					</AmountDisplay>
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
					<Content>Date</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<DateDisplay>
					<Type>Display</Type>
					<Content><mba:out name="DATE" object="cache" /></Content>
					
					<Style>BodytextCol2</Style>
				</DateDisplay>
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
					<Content>Transfer proceeds to</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TransferDisplay>
					<Type>Display</Type>
					<Content><mba:out name="TRANSFER_TYPE" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TransferDisplay>
			</List>
		</ComboList>
	</Combo4>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<c:set var="Transfermode"  value="${requestScope['UI_CACHE_MANAGER'].cache['TRANSFERTYPE']}" />
	<c:if test="${Transfermode=='account'}">	
	<Combo5>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account no.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<DebitAccountDisplay>
					<Type>Display</Type>
					<Content><mba:out name="DEPSITACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</DebitAccountDisplay>
			</List>
		</ComboList>
	</Combo5>
	</c:if>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_OFFLINE']}" />
	
	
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
	

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</FixedDeposit_BreakConfirm>