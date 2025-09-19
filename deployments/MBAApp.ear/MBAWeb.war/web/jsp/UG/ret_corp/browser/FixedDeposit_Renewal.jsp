<%@ include file="CommonInclude.jsp" %>
<FixedDeposit_Renewal>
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
			<mba:favorite/>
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

	<Deposit_Account>
		<Type>Options</Type>
		<Title>Deposit account*</Title>
		<Style>BodyText</Style>
	
		<Options>
		
			
			
			<mba:forEach items="${ValueObject2}" var="accounts">
				<Option>
						<Content><mba:out value="${accounts.accountNumber}"  entity="ACCOUNTID"/></Content>
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
				</Option>
			</mba:forEach>
		</Options>
	</Deposit_Account>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>FixedDeposit_Renewal</Content>
     </helpPage>

     <Text1>
		<Type>Display</Type>
		<Content>Renewal instructions</Content>
		<Style>headerText</Style>
	</Text1>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<RENEWAL>
				<Type>Options</Type>
				<Title>Type*</Title>
				<Style>BodyText</Style>
				
				<Options>
				
					
					
					<mba:forEach items="${ValueObject4}" var="Renewal">
				<Option>
					<Content><mba:out value="${Renewal.description}" /></Content>
					<Value><mba:out value="${Renewal.code}"/></Value>
				</Option>
			</mba:forEach>
				</Options>
	</RENEWAL>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	<INITOR_ID>
		<Type>Options</Type>
		<Title>Redeem Account No.</Title>
		<Style>BodyText</Style>
	
		<Options>
		
			<Option>
					<Content>Select</Content>
					
				</Option>
			
			<mba:forEach items="${ValueObject1}" var="accounts">
				<Option>
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
				</Option>
			</mba:forEach>
		</Options>
	</INITOR_ID>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
 <ComboPeriod>
			<Type>Combo</Type>
			<ComboList>
			
			<List>
					<Period>
			     <Type>Display</Type>
			      <Content>Period</Content>
                   	</Period>
	
				</List>
				<List>
					<Space>
						<Type>Space</Type>
						<Value>
							&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						</Value>
					</Space>
				</List>
				<List>
					<depositDurationMonths>
					     <Type>Number</Type>
						 <Content></Content>
						<Size>2</Size>
						<Rqd></Rqd>
						<Style>comboText</Style>
					</depositDurationMonths>
				</List>
					<List>
					<Space>
						<Type>Space</Type>
						<Value>
							&amp;#160;&amp;#160;
						    
						</Value>
					</Space>
				</List>
				<List>
					<Space>
						<Type>Display</Type>
						
						<Content>(Months)</Content>
					</Space>
				</List>
				<List>
					<Space>
						<Type>Space</Type>
						<Value>
							&amp;#160;&amp;#160;
						    
						</Value>
					</Space>
				</List>
				<List>
					<depositDurationDays>
						<Type>Number</Type> 
						<Content></Content>
						<Size>3</Size>
                        <Rqd></Rqd>
						<Style>comboText</Style>
					</depositDurationDays>
				</List>
				<List>
					<Space>
						<Type>Space</Type>
						<Value>
							&amp;#160;&amp;#160;
						    
						</Value>
					</Space>
				</List>
				<List>
					<Space>
						<Type>Display</Type>
						<Value>
							&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						</Value>
						<Content>(Days)</Content>
					</Space>
				</List>
			</ComboList>
		</ComboPeriod>

	<line2>
		<Type>LineBreak</Type>
	</line2>
	<Text1>
		<Type>Display</Type>
		<Content>Interest instructions</Content>
		<Style>headerText</Style>
	</Text1>
	
	
	<line2>
		<Type>LineBreak</Type>
	</line2>
	<Combo1InstructType>
					<Type>Combo</Type>
					<ComboList>
					<List>
	<InstructType>
		<Type>RadioButton</Type>
		<Title></Title>
		<DisplayStyle>OBO</DisplayStyle>
		<Style>BodyText</Style>
		<Rqd></Rqd>
		<Options>
			<Option>
				<Content>Reinvest</Content>
				<Value>CalculateInflow</Value>
				<Checked>1</Checked>
			</Option>
			
		</Options>
	</InstructType>
	</List>
	<List>
					<Space>
						<Type>Space</Type>
						<Value>
							&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						</Value>
					</Space>
				</List>
	<List>
	<Inflow>
				<Type>Options</Type>
				<Title></Title>
				<Style>BodyText</Style>
				<Rqd></Rqd>
				<Options>
				
					
					
					<mba:forEach items="${ValueObject5}" var="inflow">
				<Option>
					<Content><mba:out value="${inflow.description}" /></Content>
					<Value><mba:out value="${inflow.code}"/></Value>
				</Option>
			</mba:forEach>
				</Options>
	</Inflow>
	
	</List>
	</ComboList>
	</Combo1InstructType>
	 <line4>
	 		<Type>LineBreak</Type>
	</line4>
	<Combo2InstructType>
					<Type>Combo</Type>
					<ComboList>
					<List>
	<InstructType>
		<Type>RadioButton</Type>
		<Title></Title>
		<DisplayStyle>OBO</DisplayStyle>
		<Style>BodyText</Style>
		<Rqd></Rqd>
		<Options>
			<Option>
				<Content>Redeem</Content>
				<Value>CalculateOutflow</Value>
			</Option>
			
		</Options>
	</InstructType>
	</List>
	<List>
					<Space>
						<Type>Space</Type>
						<Value>
							&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
						</Value>
					</Space>
				</List>
	<List>
	<Outflow>
											<Type>Options</Type>
										
											<Title></Title>
											<Style>BodyText</Style>
											<Rqd></Rqd>
											<Options>
											
												
												<mba:forEach items="${ValueObject6}" var="outflow">
											<Option>
												<Content><mba:out value="${outflow.description}" /></Content>
												<Value><mba:out value="${outflow.code}"/></Value>
											</Option>
										</mba:forEach>
											</Options>
	                                                 </Outflow>
	
	</List>
	</ComboList>
	</Combo2InstructType>
         <line4>
	 		<Type>LineBreak</Type>
	</line4>
	<RequestId>
		<Type>HiddenDisplay</Type>
		<Content>FDR</Content>
	</RequestId>
    
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Continue</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>
    
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>
</FixedDeposit_Renewal>