<%@ include file="CommonInclude.jsp" %>
<Android_DematISINEnquiry>
<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>ISIN Enquiry</Name>
                                                <HeadIndicator>ISIN Enquiry</HeadIndicator>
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
                                                
                                                <!--<Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->

                                              <Endflg>EndHere</Endflg>
                                              <Flg>Y</Flg>

                                </Data>
                </HeaderCustom>	
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>myfbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style</Style>
		<ComboList> 
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Company Name:</Content>
						<Style>ar_myFBAmount1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<Company>
					<Type>Text</Type>
					<Style>ar17_MyFBChequeNo2</Style>
				</Company>
			</List>
		</ComboList>
	</Combo1>
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Scrip Name:</Content>
						<Style>ar_myFBAmount2</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<Scrip>
					<Type>Text</Type>
					<Style>ar_MyFBChequeNo2</Style>
				</Scrip>
			</List>
		</ComboList>
	</Combo1>	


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
					<OnClick>Android_AccountHome</OnClick>
				</ButtonConfirm>
			</List>
			<List>
				<GetStatus>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Get Status</Value>
					<Style>FB_myFBSubmit</Style>
				</GetStatus>
			</List>
			
		</ComboList>
	</ButtonCombo>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>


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
</Android_DematISINEnquiry>