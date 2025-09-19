<%@ include file="CommonInclude.jsp" %>
<EditIMPSBeneficiaryPreview>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Modify Beneficiary</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Head_Image>xxx xxx 7590 INR</Head_Image>
			<Head_Content1>Steve</Head_Content1>
			<Head_Content2>27th June 2012 |15:45:54</Head_Content2>
			<Head_Content3>xxx xxx 7590 INR</Head_Content3>
			<dummy>dummy</dummy>
			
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

	<Display>
					<Type>Display</Type>
					<Content>Beneficiary Details</Content> 
					<Style>FBJAmount</Style> 
				</Display>
	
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
					<Content>Nick Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="NICK_NAME" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
		<mba:choose>
	<mba:when test="${not empty(MMID)}">
	
	<MMID_MOBILENO_DISP>
								<Display>
									<Type>Display</Type>
									<Content>MMID &amp; Mobile No. of Beneficiary</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</MMID_MOBILENO_DISP>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				
	<Combo3>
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
	</Combo3>
	
	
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
					<Content>Mobile No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="MOBILE_NO" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
					</mba:when>

</mba:choose>
<mba:choose>

	<mba:when test="${not empty(CREDIT_ACCOUNT)}">
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
				<ACCNO_IFSC_DISP>
								<Display>
									<Type>Display</Type>
									<Content>Account No. &amp; IFSC of Beneficiary</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</ACCNO_IFSC_DISP>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				
	<Combo3>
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
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="CREDIT_ACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	
	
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
					<Content>IFSC</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="IFSC_CODE" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	</mba:when>

</mba:choose>
	<mba:authorization/>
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
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			
			<List>
				
				<Cancel>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Cancel</Value>
				<Style>FBcancel_button</Style>
				<OnClick>Android_TransactionMenu</OnClick>
				</Cancel>
			</List>
			
			<List>
				<BtnEditIMPSBenfConfirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</BtnEditIMPSBenfConfirm>
	
			</List>	
		</ComboList>
	</ButtonCombo>	
	 <LineBreak1>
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
</EditIMPSBeneficiaryPreview>
