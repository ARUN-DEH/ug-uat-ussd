<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<IMPSBENFFundsTransferConfirmation>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Using IMPS Beneficiary</Name>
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
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>



	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<mba:set var="acct" value="${cfn:split(param.account,'%')[0] }"></mba:set>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${acct}" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	


	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>


<mba:set var="selectedBenfIndex" value="${BENF_NICKNAME}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">
<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>	
	<MMID>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.bnfMmid}"/></Content>
	</MMID>
	<MobileNumber>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Content>
	</MobileNumber>
		<BNF_ACCT_NUMBER>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.bnfAcid}</Content>
	</BNF_ACCT_NUMBER>
	<IFSCCode>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.ifscCode}</Content>
	</IFSCCode>
	</mba:when>
	</mba:choose>
	</mba:forEach>
	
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
					<Content><mba:out value="${ENTRY_AMT}" entity="AMOUNT" /> INR</Content>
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
					<Content>Remarks</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${Remarks}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo8>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>





	
<mba:authorization/> 
 
 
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
			<BtnIMPSBenfFTConfirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</BtnIMPSBenfFTConfirm>
			</List>
		</ComboList>
	</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/>				
				<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
                      
              </Data>        
    </Back>
</IMPSBENFFundsTransferConfirmation>