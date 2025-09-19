<%@ include file="CommonInclude.jsp" %>
<FixedDeposit_Open>
	
	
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
					<Content>Open Fixed Deposit</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
  <mba:Help/>  
  <mba:favorite/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		</ComboList>
	</Combo1>
      
    <Line2>
		<Type>LineBreak</Type>
	</Line2>			
		
		<AMOUNT>
			<Type>Number</Type>
			<Title>Deposit Amount</Title>
			<Size>10</Size>
			<Rqd>True</Rqd>
			<Style>DecimalField</Style>
	   </AMOUNT>
	
	 <line3>
		<Type>LineBreak</Type>
	</line3>
	 <Combo2>
				<Type>Combo</Type>
				<ComboList>
				<List>
						<Period>
				     <Type>Display</Type>
				      <Content>Period</Content>
	                   	</Period>
		
					</List>
					
					<List>
						<depositDurationMonths>
							 <Type>Number</Type> 
							<Content></Content>
							<Size>2</Size>
							<TSize>6</TSize>
							<Rqd></Rqd>
							<Style>comboText</Style>
						</depositDurationMonths>
					</List>
					
					<List>
						<depositDurationDays>
							
							<Type>Number</Type>
							<Content></Content>
							<Size>3</Size>
							<TSize>6</TSize>
							<Rqd></Rqd>
							<Style>comboText</Style>
						</depositDurationDays>
					</List>
					
				</ComboList>
			</Combo2>
	<Combo3>
				<Type>Combo</Type>
				<ComboList>
				 <List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List>
					<List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List>
					<List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List>
					<List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List>
					<List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List> 
					<List>
						<Months>
							<Type>Display</Type>
							
							<Content>(Months)</Content>
						</Months>
					</List>
					 <List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List>
					<List>
						<Space>
							<Type>Space</Type>
							<Value>
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
								&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
							</Value>
						</Space>
					</List> 
					 <List>
						<Days>
							<Type>Display</Type>
							
							<Content>(Days)</Content>
						</Days>
					</List> 
				</ComboList>
		</Combo3>
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>FixedDeposit_Open</Content>
	     </helpPage>	
	
<line4>
	<Type>LineBreak</Type>
</line4>
 <INITOR_ID>
			<Type>Options</Type>
			<Title>Account No.*</Title>
			<Style>BodyText</Style>
			
			<Options>
			
				
				<mba:forEach items="${ValueObject1}" var="accounts">
					<Option>
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
							<Value><mba:out value="${accounts.accountNumber}"/></Value>
					</Option>
				</mba:forEach>
			</Options>
	</INITOR_ID>
	<line5>
	   <Type>LineBreak</Type>
       </line5>
      <DATE>
		<Type>Text</Type>
		<Title>Date</Title>
		<Value><mba:out name="FROM_DATE" object="cache" /></Value>
		<Rqd>True</Rqd>
		<Size>20</Size>
		<Style>BodyText</Style>
	   </DATE>
	   <line5>
	   <Type>LineBreak</Type>
       </line5>
	   <IDNO>
			<Type>Text</Type>
			<Title>Identification Number</Title>
			<Size>10</Size>
			<Style>BodyText</Style>
	   </IDNO>
<line5>
	<Type>LineBreak</Type>
</line5>
	
<BRANCH>
			<Type>Options</Type>
			<Title>Branch*</Title>
			<Style>BodyText</Style>
			
			<Options>
			
				
				
				<mba:forEach items="${ValueObject7}" var="branch" varStatus="position">
					<Option>
							<Content><mba:out value="${branch.branchName}" /></Content>
							<Value><mba:out value="${position.index}"/></Value>
					</Option>
				</mba:forEach>
			</Options>
	</BRANCH>
	




<line7>
	<Type>LineBreak</Type>
</line7>


<TaxOperative>
	<Type>RadioButton</Type>
	<Title>Tax Operative</Title>
	<DisplayStyle>C</DisplayStyle>
	<Style>BodyText</Style>
	<Rqd>True</Rqd>
	<Options>
	
	
	<Option>
		<Content>No</Content>
		<Value>No</Value>
		<Checked>1</Checked>
	</Option>
	<Option>
		<Content>Yes</Content>
		<Value>Yes</Value>
		
	</Option>
	</Options>
</TaxOperative>
	
<line8>
	<Type>LineBreak</Type>
</line8>
<InstructionHeader>
		<Type>Display</Type>
		<Content>Renew/Redeem Instructions</Content>
		<Style>BodyText</Style>
	</InstructionHeader>
	<line8>
	<Type>LineBreak</Type>
</line8>
	<TRANSFERTYPE>
	<Type>RadioButton</Type>
	<Title>Transfer Proceeds To</Title>
	<DisplayStyle>C</DisplayStyle>
	<Style>BodyText</Style>
	<Rqd>True</Rqd>
	<Options>
		<Option>
		<Content>Account</Content>
		<Value>MyAcc</Value>
		<Checked>1</Checked>
		</Option>
		<Option>
		<Content>Cheque</Content>
		<Value>Cheque</Value>
		</Option>
	</Options>
</TRANSFERTYPE>
<line15>
	<Type>LineBreak</Type>
</line15>

<PrincipalMaturity>
	<Type>RadioButton</Type>
	<Title>Principal Maturity</Title>
	<DisplayStyle>C</DisplayStyle>
	<Style>BodyText</Style>
	<Rqd>True</Rqd>
	<Options>
		<Option>
		<Content>Renew</Content>
		<Value>Renew</Value>
		<Checked>1</Checked>
		</Option>
		<Option>
		<Content>Redeem</Content>
		<Value>Redeem</Value>
		
		</Option>
	</Options>
</PrincipalMaturity>
<line15>
	<Type>LineBreak</Type>
</line15>
<Interest>
		<Type>Display</Type>
		<Content>Interest Instruction</Content>
		<Style>BodyText</Style>
	</Interest>
	<line15>
	<Type>LineBreak</Type>
</line15>
	<Combo1>
					<Type>Combo</Type>
					<ComboList>
					<List>
	<InstructType>
		<Type>RadioButton</Type>
		<Title></Title>
		<DisplayStyle>OBO</DisplayStyle>
		<Style>BodyAlignText</Style>
		<Rqd></Rqd>
		<Options>
			<Option>
				<Content>Renew</Content>
				<Value>RenInt</Value>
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
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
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
	</Combo1>
	 <line4>
	 		<Type>LineBreak</Type>
	</line4>
	<Combo1>
					<Type>Combo</Type>
					<ComboList>
					<List>
	<InstructType>
		<Type>RadioButton</Type>
		<Title></Title>
		<DisplayStyle>OBO</DisplayStyle>
		<Style>BodyAlignText</Style>
		<Rqd></Rqd>
		<Options>
			<Option>
				<Content>Redeem</Content>
				<Value>RedInt</Value>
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
						    &amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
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
											
											
												
												<mba:forEach items="${ValueObject5}" var="outflow">
											<Option>
												<Content><mba:out value="${outflow.description}" /></Content>
												<Value><mba:out value="${outflow.code}"/></Value>
											</Option>
										</mba:forEach>
											</Options>
	                                                 </Outflow>
	
	</List>
	</ComboList>
	</Combo1>


<line15>
	<Type>LineBreak</Type>
</line15>

<NextRq>
	<Type>Button</Type>
	<DisplayType>Submit</DisplayType>
	<BtnValue>Continue</BtnValue>
	<Value>Continue</Value>
	<Style>SelectButton</Style>
</NextRq>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam/>
</FixedDeposit_Open>
