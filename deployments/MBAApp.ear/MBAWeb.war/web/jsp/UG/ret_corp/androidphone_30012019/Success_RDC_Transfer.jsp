<%@ include file="CommonInclude.jsp" %>
<Success_RDC_Transfer>
	
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Deposit Cheque</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy>xxx xxx 7590 INR</Dummy>
			<Dummy>Steve</Dummy>
			<Dummy>27th June 2012 |15:45:54</Dummy>
			<Dummy>xxx xxx 7590 INR</Dummy>
			<Dummy>dummy</Dummy>
			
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
             <Flg>N</Flg>
		</Data>
	</HeaderCustom>	
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Combo1>
		<Type>Combo</Type>
		<Style>FBConfirmationCombo</Style>
		<ComboList>
			<List>
				<Image1>
					<Type>Image</Type>
					<ImgSrc>tickmark.png</ImgSrc>
					<AltText>No description of the image</AltText>
					<DisplayStyle>IMG</DisplayStyle>
					<Style>FBretimgstyleft</Style>
					<ScaleFactor>.5</ScaleFactor>
				</Image1>
			</List>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>Cheque deposited successfully</Content>
					<Style>FBConfirmationMsgDisp</Style>
				</Display>
			</List>
		</ComboList>
	</Combo1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Text>
		<Type>Display</Type>
		<Content>Transaction ID</Content>
		<Style>FBret_disp11</Style>
	</Text>
	<Text>
		<Type>Display</Type>
		<Content>${TRANSACTION_ID}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>
				
	<Text>
		<Type>Display</Type>
		<Content>Deposit To</Content>
		<Style>FBret_disp11</Style>
	</Text>
	<Text>
		<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /> - ${ValueObject1[CREDIT_ACCOUNT].accountNickName}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>

	<Text>
		<Type>Display</Type>
		<Content>Amount</Content>
		<Style>FBret_disp11</Style>
	</Text>
	<Text>
		<Type>Display</Type>
		<Content>${TXN_CRN} ${ENTRY_AMT}</Content>
		<Style>FBret_disp11</Style>
	</Text>
	
	<Line>
		<Type>Line</Type>
	</Line>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<mba:menuAccess menuid="RINFT,CINFT">
		<BtnAnotherDeposit>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>Make Another Deposit</Value>
			<Style>FB_myFBSubmit</Style>
			 <OnClick>Android_Initiate_RDC_Transfer&amp;menuId=SLFT</OnClick>
		</BtnAnotherDeposit>
	</mba:menuAccess>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>N</BackRqd>
			<ToastMessage>Back disabled</ToastMessage>
		</Data>
	</Back>

</Success_RDC_Transfer>