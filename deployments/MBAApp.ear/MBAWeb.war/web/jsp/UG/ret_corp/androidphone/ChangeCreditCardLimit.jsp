<%@ include file="CommonInclude.jsp" %>
<ChangeCreditCardLimit>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Change Credit Card Limit</Name>
			<HeadIndicator>Change credit Limit</HeadIndicator>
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
	<CARDNO>
						<Type>Custom</Type>
						<DataTypeName>SimpleAccordian</DataTypeName>
						<Data>
							<Style1>FBHeadingLeft</Style1>
							<Style2>Dashboard</Style2>
							<Name>Account Details</Name>
	
							<Headerinfo>Headerinfo</Headerinfo>
							<Content1>fbDateText_Layout</Content1>
							<Content2>FBheadlogout</Content2>
							<Content3>FBmainheader</Content3>
							<Content4>fbfinacleogo</Content4>
	
							<Icon1>alertson_normal.png</Icon1>
							<Link1>NA_DepChq</Link1>
							<Icon2>statistics_normal.png</Icon2>
							<Link2>NA_DepChq </Link2>
							<Icon3>sale_normal.png</Icon3>
							<Link3>NA_DepChq </Link3>
							<Icon4>favourite_normal.png</Icon4>
							<Link4>NA_DepChq</Link4>
							<Icon5>preferences_normal.png</Icon5>
							<Link5>NA_DepChq</Link5>
	
							<Himg1>More_icon.png</Himg1>
							<Hlink1>NA_DepChq</Hlink1>
	
							<Himg3>faq_btn.png</Himg3>
							<Hlink3>NA_DepChq</Hlink3>
							<EndFlag>EndHere</EndFlag>
	
							<asd></asd>
							<TextView>Card No.</TextView>
							<Style>Display_ActDisplays1</Style>
							<Hint></Hint>
							<Style>Actext3</Style>
	
							<Title>Select</Title>
							<Style>titleLeftDisplay_Expand12</Style>
							<DataPerRow>1</DataPerRow>
	
							<mba:forEach items="${ValueObject4}" var="accounts">
							<ccnum>
							<Content><mba:out value="${accounts.accId}" entity="CREDITCARDNO"/></Content>
						
							</ccnum>
							<Style>titleLeftDisplay_Expands</Style>
							<Value><mba:out value="${accounts.accId}" />|<mba:out value="${accounts.accountIndex}" /></Value>
							</mba:forEach>
							
						</Data>
					</CARDNO>


	

	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>



	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>New Limit</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>



			<List>
				<xxxx>
					<NEWLIMIT>
						<Type>Number</Type>
						<Size><mba:out name="LIMIT_SIZE" object="cache" /></Size>
						<PlaceHolder>0.0</PlaceHolder>
						<Rqd>True</Rqd>
						<Value><mba:out name="NEWLIMIT" object="cache" /></Value>
						<Style>Actext3</Style>
					</NEWLIMIT>
				</xxxx>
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
						<Content>Remarks</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>



			<List>
				<xxxx>
					<REMARKS>
						<Type>Text</Type>
						<Size><mba:out name="REMARKS_SIZE" object="cache" /></Size>
						<Placeholder>Ms</Placeholder>
						<Value><mba:out name="REMARKS" object="cache" /></Value>
						<Style>Actext3</Style>
					</REMARKS>
				</xxxx>
			</List>


		</ComboList>
	</Combo1>


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>ar_myFBSubmit</Style>
					
				</Confirm>

			</List>
			
		</ComboList>
	</ButtonCombo>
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
</ChangeCreditCardLimit>