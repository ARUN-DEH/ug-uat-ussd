<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ page buffer="128kb" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<IMPSMerchantPaymentSuccess>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<HeadIndicator>NotHead</HeadIndicator>
			<Name>IMPS Merchant Payment</Name>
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
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<mba:choose>			
	<mba:when test="${cm.cache['EB_MESSAGE'] eq 'null' or cm.cache['EB_MESSAGE'] eq null }">						
		<List>
				<Display>
					<Type>CenterDisplay</Type>
					<Content> Your Transaction completed successfully </Content>
					<Style>FBretDisp1_new</Style>
				</Display>
		</List>
			
		<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Reference #</Content>
					<Style>FBretDisp1_new</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${cm.cache['TransactionDetails'].impsTxnRefNo}"/></Content>
					<Style>FBretDisp1_new</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>
		 
	
	</mba:when>
			
	<mba:otherwise>
			<Display>
					<Type>CenterDisplay</Type>
					<Content><mba:out value="${cm.cache['EB_MESSAGE']}"/></Content>
					<Style>FBretDisp1_new</Style>
				</Display>
	</mba:otherwise>
			
			</mba:choose>
			<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
		<List>
	<mba:menuAccess menuid="IMPSPM">
		<BtnMakeAnotherPmt>
			<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
			<Value>Make Another Payment</Value>
			<Style>FB_myFBSubmit</Style>
					<OnClick></OnClick>
		</BtnMakeAnotherPmt>
	 </mba:menuAccess>
			
		</List>
			<List>
				<BtnOk>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>OK</Value>
				<Style>FBretOKbutton_Left</Style>
				<OnClick>Android_PaymentMenu</OnClick>
			</BtnOk>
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

</IMPSMerchantPaymentSuccess>