<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_OpenConfirm>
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
      
      <Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Deposit Amount</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AMOUNTDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="AMOUNT" object="cache" entity="AMOUNT" /></Content>
					<Style>BodytextCol2</Style>
				</AMOUNTDISPLAY>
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
						<Content>Period</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<PeriodDISPLAY>
						<Type>Display</Type>
						<Content><mba:out name="DURATION_MONTHS" object="cache" /> Months <mba:out name="DURATION_DAYS" object="cache" /> Days </Content>
						<Style>BodytextCol2</Style>
					</PeriodDISPLAY>
				</List>
			</ComboList>
	</Combo2>
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>FixedDeposit_OpenConfirm</Content>
	     </helpPage>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo8>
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
				<Debit_AccountDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="Debit_Account" object="cache" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</Debit_AccountDISPLAY>
			</List>
		</ComboList>
	</Combo8>
	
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
				<DATEDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="DATE" object="cache" /></Content>
					
					<Style>BodytextCol2</Style>
				</DATEDISPLAY>
			</List>
		</ComboList>
	</Combo3>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
   <Combo5>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Identification Number</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<IDNODISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="IDNO" object="cache" /></Content>
					
					<Style>BodytextCol2</Style>
				</IDNODISPLAY>
			</List>
		</ComboList>
	</Combo5>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:set var="branch" value="${cm.cache['Selected_Branch']}"></mba:set> 
	
	<Combo4>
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
				<BranchDISPLAY>
					<Type>Display</Type>
					
					 <Content><mba:out value="${branch.branchName}" /></Content> 
					<Style>BodytextCol2</Style>
				</BranchDISPLAY>
			</List>
		</ComboList>
	</Combo4>
		
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
		
			<List>
				<Text1>
					<Type>Display</Type>
					<Content>Tax Operative</Content>
					<Style>BodytextCol1</Style>
				</Text1>
			</List>
		
			<List>
				<TaxOperativeDisplay>
					<Type>Display</Type>
					<Content><mba:out name="TaxOperative" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TaxOperativeDisplay>
			</List>
			
		</ComboList>
	</Combo3>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<InstructionHeaderDISPLAY>
		<Type>Display</Type>
		<Content>Renew/Redeem Instructions</Content>
		<Style>BodyText</Style>
	</InstructionHeaderDISPLAY>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo4>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Transfer Proceeds To</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TRANSFERTYPEDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="TRANSFER_TYPE" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TRANSFERTYPEDISPLAY>
			</List>
		</ComboList>
	</Combo4>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
		<List>
			<Text1>
				<Type>Display</Type>
				<Content>Principal Maturity</Content>
				<Style>BodytextCol1</Style>
			</Text1>
		</List>
		
			<List>
				<PrincipalMaturityDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="PrincipalMaturity" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</PrincipalMaturityDISPLAY>
			</List>
			
		</ComboList>
	</Combo3>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<InterestDISPLAY>
		<Type>Display</Type>
		<Content>Interest Instruction</Content>
		<Style>BodyText</Style>
	</InterestDISPLAY>
	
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
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<InOutflowDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="INOUTFLOW_DISPLAY" object="cache" /></Content>
					
					<Style>BodytextCol2</Style>
				</InOutflowDISPLAY>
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
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_OFFLINE']}" />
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
	
</FixedDeposit_OpenConfirm>