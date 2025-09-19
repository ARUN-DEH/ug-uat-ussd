<%@ include file="CommonInclude.jsp" %>
<AddIMPSBeneficiaryPreview>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Add Beneficiary</Name>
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
					<Content>${NICK_NAME}</Content>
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
	<Line>
		<Type>Linebreak</Type>
		<Style>FBret_line</Style>
	</Line>
	
	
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
					<Content>${MMID}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	
	
	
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
					<Content>${MOBILE_NO}</Content>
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
					<Content>${CREDIT_ACCOUNT}</Content>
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
					<Content>${IFSC_CODE}</Content>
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
				
				<CancelRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Cancel</Value>
				<Style>FBcancel_button</Style>
				<OnClick>Android_TransactionMenu</OnClick>
				</CancelRq>
			</List>
			
			<List>
				<BtnAddIMPSConfirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</BtnAddIMPSConfirm>
	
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
</AddIMPSBeneficiaryPreview>
