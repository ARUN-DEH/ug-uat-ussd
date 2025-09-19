<%@ include file="CommonInclude.jsp" %>
<FDRenewal_Confirm>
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
					<Content>Renew Fixed Deposit</Content>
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
					 <Style>BodytextCol3</Style> 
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
	      <Content>FDRenewal_Confirm</Content>
	     </helpPage>

	<Text1>
		<Type>Display</Type>
		<Content>Renewal instructions</Content>
		<Style>headerText</Style>
	</Text1>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo2>
			<Type>Combo</Type>
			<ComboList>
			
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Type</Content>
						 <Style>BodytextCol3</Style>
					</Text>
				</List>
				
				<List>
					<RenewalDisplay>
						<Type>Display</Type>
						<Content><mba:out name="RENEWAL_DISPLAY" object="cache" /></Content>
						
						 <Style>BodytextCol2</Style>
					</RenewalDisplay>
				</List>
			</ComboList>
	</Combo2>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<mba:set var="redeem" value="${Redeem_Account}"></mba:set>   
    <mba:set var="dummyVal" value=""></mba:set>
       <Combo2>
	    			<Type>Combo</Type>
	    			<ComboList>
	    			
	    				<List>
	    					<Text>
	    						<Type>Display</Type>
	    						<Content>Redeem Account No.</Content>
	    						 <Style>BodytextCol3</Style>
	    					</Text>
	    				</List>
	    				
	    				<List>
	    					<RedeemAccountDisplay>
	    						<Type>Display</Type>
	    						 <c:if test="${redeem != dummyVal}">
	    						<Content><mba:out name="Redeem_Account" object="cache" entity="ACCOUNTID"/></Content>
	    						</c:if>
	    						<c:if test="${redeem == dummyVal}">
							    <Content></Content>
	    						</c:if>
	    						 <Style>BodytextCol2</Style>
	    					</RedeemAccountDisplay>
	    				</List>
	    			</ComboList>
	</Combo2>


		<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo5>
		<Type>Combo</Type>
		<ComboList>
		
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Period</Content>
					 <Style>BodytextCol3</Style>
				</Text>
			</List>
			
				<List>
				<PeriodDisplay>
					<Type>Display</Type>
					<Content><mba:out name="DURATION_MONTHS" object="cache" /> months   <mba:out name="DURATION_DAYS" object="cache" /> days</Content>
					 <Style>BodytextCol2</Style>
				</PeriodDisplay>
			</List>
		</ComboList>
	</Combo5>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Text1>
		<Type>Display</Type>
		<Content>Interest instructions</Content>
		<Style>headerText</Style>
	</Text1>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
		
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="INSTRUCTION_TYPE" object="cache" /></Content>
					 <Style>BodytextCol3</Style> 
				</Text>
			</List>
			
			<List>
				<InflowDisplay>
					<Type>Display</Type>
					<Content><mba:out name="INOUTFLOW_DISPLAY" object="cache" /></Content>
					
					<Style>BodytextCol2</Style> 
				</InflowDisplay>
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
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_OFFLINE']}" />
	
        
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
</FDRenewal_Confirm>