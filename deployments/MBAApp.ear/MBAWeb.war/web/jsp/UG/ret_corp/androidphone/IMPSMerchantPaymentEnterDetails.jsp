<%@ include file="CommonInclude.jsp" %>
<IMPSMerchantPaymentEnterDetails>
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

			<mba:favorite/>
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>



	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>From</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

	<List>
	<account>
			<Type>Options</Type>
			<TSize>100</TSize>

			<Style>FBOptionDisplay3</Style>
			<Options>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			 <mba:if test="${not empty accounts.accountNumber}">
				<Option>
					<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
					<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountBankCode}"/>|<mba:out value="${accounts.accountBranchCode}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
				</Option>
			</mba:if>
			</mba:forEach>
			</Options>				
	</account>
	</List>
	</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>MMID</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			
			<List>
				<MMID>
					<Type>Number</Type>
					<Rqd>True</Rqd>
					<Value></Value>
					<Size>7</Size>
					<PlaceHolder></PlaceHolder>
					<Style>Actext3</Style>
				</MMID>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Mobile No.</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			<List>
			<MobileNumber>
					<Type>Number</Type>
					<Placeholder></Placeholder>
					<Rqd>True</Rqd>
					<Size>10</Size>
					<Style>Actext3</Style>
			</MobileNumber>
			</List>
			
			
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Amount INR</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<ENTRY_AMT>
					<Type>Number</Type>
					<Value></Value>
					<Rqd>True</Rqd>
					<Size>12</Size>
					<Placeholder></Placeholder>
					<Style>Actext3</Style>
				</ENTRY_AMT>
			</List>
			
			
			
			
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	

	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Reference</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
				
			<List>
				<REFERENCE>
					<Type>Text</Type>
					<Value></Value>
					<Rqd>True</Rqd>
					<Size>15</Size>
					<Placeholder></Placeholder>
					<Style>Actext3</Style>
				</REFERENCE>
			</List>
			
			
			
		</ComboList>
	</Combo1>
					
					
			
		
			
			
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_PaymentMenu</OnClick>
							</ButtonConfirm>
						</List>
						<List>
							<BtnIMPSMerchantPmt>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
								<OnClick></OnClick>
							</BtnIMPSMerchantPmt>
						</List>
					</ComboList>
				</ButtonCombo>
				
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
	               <Type>Custom</Type>
					<DataTypeName>CustomBack</DataTypeName>
	              <Data>
	                        <BackRqd>Y</BackRqd>
	              </Data>        
    	</Back>


</IMPSMerchantPaymentEnterDetails>