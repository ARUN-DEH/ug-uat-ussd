<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<Android_IMPSIFSCFundsTransfer>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Using IFSC And Account No</Name>
			<HeadIndicator>Transfers</HeadIndicator>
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

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>


			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			
			<mba:set var="acct" value="${cm.cache['AcctID']}"/>			
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${cm.cache['AcctID']}" entity="ACCOUNTID"/></Content>
					<!--Content>${fn:maskAccount(acct)}</Content-->
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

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
					<Content>Beneficiary IFSC:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${param.IFSCCode }</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>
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
					<Content>Beneficiary Account No:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${param.BNF_ACCT_NUMBER}" entity="ACCOUNTID"/></Content>
					<!-- <Content>${fn:maskAccount(param.BNF_ACCT_NUMBER)}</Content>-->
					<Style>FBret_disp22</Style>
				</Text>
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
					<Content>Amount:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${fn:formatNumber(param.ENTRY_AMT) }" entity="AMOUNT" /> INR</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>



	<Combo8>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${fn:getCurDate(cm) }</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo8>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

<Combo8>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="Remarks" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo8>




	
<mba:authorization/>

<!-- 
<AuthModeLabel>
<Display><Type>Display</Type><Content>Transaction Password</Content><Style>Akh_FBAmount1</Style></Display>
</AuthModeLabel>
<AuthMode>
<Mode><Type>Password</Type><PlaceHolder></PlaceHolder><Style>Akh_FBText2</Style></Mode></AuthMode> 
 
  -->
 
 
 
 
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>


	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_TransactionMenu</OnClick>
				</Button>
			</List>
			<List>
				<SubmitRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>FBSuccessIFSC</OnClick>
				</SubmitRq>

			</List>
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
	</LineBreak1>


	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<account>
		<Type>HiddenDisplay</Type>
		<Content>${param.account }</Content>
	</account>
	<ENTRY_AMT>
		<Type>HiddenDisplay</Type>
		<Content>${param.ENTRY_AMT }</Content>
	</ENTRY_AMT>
	<BNF_ACCT_NUMBER>
		<Type>HiddenDisplay</Type>
		<Content>${param.BNF_ACCT_NUMBER }</Content>
	</BNF_ACCT_NUMBER>
	<IFSCCode>
		<Type>HiddenDisplay</Type>
		<Content>${param.IFSCCode }</Content>
	</IFSCCode>
	<Remarks>
		<Type>HiddenDisplay</Type>
		<Content>${param.Remarks}</Content>
	</Remarks>
		
				
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/>				
				<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
                      
              </Data>        
    </Back>
</Android_IMPSIFSCFundsTransfer>