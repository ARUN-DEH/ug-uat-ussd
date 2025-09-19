<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<IMPSMerchantPaymentPreviewConfirmation>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>IMPS Merchant Payment</Name>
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

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			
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
	

	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>From</Content>
						<Style>FBret_disp11</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content><mba:out value="${cfn:split(account,'|')[0] }" entity="ACCOUNTID"/></Content>
						<Style>FBret_disp22</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<Line>
		<Type>Linebreak</Type>
	</Line>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>MMID</Content>
						<Style>FBret_disp11</Style>
					</Display>
				</xxxx>
			</List>
			
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out name="MMID" object="cache" /></Content>
									<Style>FBret_disp22</Style>
								</Display>
							</xxxx>
						</List>
						</ComboList>
	</Combo1>
	
	<Line>
		<Type>Linebreak</Type>
	</Line>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Mobile No.</Content>
						<Style>FBret_disp11</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Cheques>
						<Type>Display</Type>
						<Content><mba:out name="MobileNumber" object="cache" /></Content>
						<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	
	
	

<Line>
		<Type>Linebreak</Type>
	</Line>

<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Amount INR</Content>
						<Style>FBret_disp11</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Cheques> 
						<Type>Display</Type>
						<Content><mba:out name="ENTRY_AMT" object="cache" entity="AMOUNT"/></Content>
						<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
<Line>
		<Type>Linebreak</Type>
	</Line>
	
		
<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Reference</Content>
						<Style>FBret_disp11</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Cheques> 
						<Type>Display</Type>
									<Content><mba:out name="REFERENCE" object="cache" /></Content>
									<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
<Line>
		<Type>Linebreak</Type>
	</Line>
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<mba:authorization/>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentMenu</OnClick>
				</Cancel>
			</List>
			<List>
				<SubmitIMPSMerchantPayment>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick></OnClick>
				</SubmitIMPSMerchantPayment>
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
</IMPSMerchantPaymentPreviewConfirmation>

