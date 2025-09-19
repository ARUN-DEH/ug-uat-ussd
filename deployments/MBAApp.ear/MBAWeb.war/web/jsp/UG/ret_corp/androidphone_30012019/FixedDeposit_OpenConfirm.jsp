<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_OpenConfirm>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Open Fixed Deposit</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<mba:Help/>
			
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>



	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Deposit Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<AMOUNTDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="AMOUNT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</AMOUNTDISPLAY>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Period</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<PeriodDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="DURATION_MONTHS" object="cache" /> Months <mba:out name="DURATION_DAYS" object="cache" /> Days </Content>
					<Style>FBret_disp22</Style>
				</PeriodDISPLAY>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo5>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Account No.</Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List>
					<Debit_AccountDISPLAY>
						<Type>Display</Type>
						<Content><mba:out name="Debit_Account" object="cache" entity="ACCOUNTID"/></Content>
						<Style>FBret_disp22</Style>
					</Debit_AccountDISPLAY>
				</List>
			</ComboList>
	</Combo5>
	<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>
	</Line>

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<DATEDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="DATE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</DATEDISPLAY>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Identification Number</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<IDNODISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="IDNO" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</IDNODISPLAY>
			</List>
		</ComboList>
	</Combo6>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	

	<mba:set var="branch" value="${cm.cache['Selected_Branch']}"></mba:set> 

	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Branch</Content> 
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<BranchDISPLAY>
					<Type>Display</Type>
					<Content><mba:out value="${branch.branchName}" /></Content> 
					<Style>FBret_disp22</Style>
				</BranchDISPLAY>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Tax Operative</Content> 
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<TaxOperativeDisplay>
					<Type>Display</Type>
					<Content><mba:out name="TaxOperative" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</TaxOperativeDisplay>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Text1>
		<Type>Display</Type>
		<Content>Renew / Redeem Instructions</Content>
		<Style>SR_OperativeAcText</Style>
	</Text1>
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Transfer Proceeds To</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<TRANSFERTYPEDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="TRANSFER_TYPE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</TRANSFERTYPEDISPLAY>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo9>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Principal Maturity</Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List>
					<PrincipalMaturityDISPLAY>
						<Type>Display</Type>
						<Content><mba:out name="PrincipalMaturity" object="cache" /></Content>
						<Style>FBret_disp22</Style>
					</PrincipalMaturityDISPLAY>
				</List>
			</ComboList>
	</Combo9>
	<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>
	</Line>
	<Text1>
		<Type>Display</Type>
		<Content>Interest Instructions</Content>
		<Style>SR_OperativeAcText</Style>
	</Text1>
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="INSTRUCTION_TYPE" object="cache" /></Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<InOutflowDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="INOUTFLOW_DISPLAY" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</InOutflowDISPLAY>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<mba:authorization/>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_OFFLINE']}" />
		
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>DDcancelButton</Style>
					<OnClick>Android_ServiceRqs</OnClick>
				</Button>
			</List>
			 <c:if test="${offline=='Y'}">
			<List>
				<SubmitOFFline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit to RM</Value>
					<Style>DDSubmitButtons</Style>
					
				</SubmitOFFline>


			</List>
			</c:if>
			<c:if test="${online=='Y'}">
			<List>
				<SubmitOnline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit online</Value>
					<Style>DDSubmitButtons</Style>
					
				</SubmitOnline>


			</List>
			</c:if>
		</ComboList>
	</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1><LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>

</FixedDeposit_OpenConfirm>
