<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn" uri="/mbafns.tld" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="cache"></mba:set>
<Android_IMPS_Register_Success>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Register MMID</Name>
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
					<Content>MMID successfully generated</Content>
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
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
<MMIDDisplay>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>MMID</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="MMID" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</MMIDDisplay>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<MobNoDisplay>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile No</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="MobileNo" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</MobNoDisplay>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<AccountNoDisplay>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No</Content>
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
	</AccountNoDisplay>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	<ButtonConfirm>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Ok</Value>
		<Style>FBsubmit_button2</Style>
		<OnClick>Android_TransactionMenu</OnClick>
	</ButtonConfirm>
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
</Android_IMPS_Register_Success>