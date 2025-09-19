<%@ include file="CommonInclude.jsp" %>
<LinkCreditCard>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Link Credit Card</Name>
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
						<Content>Card No.</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
							<xxxx>
								<CARDNO>
									<Type>Number</Type>
									<Placeholder></Placeholder>
									<Size><mba:out name="CARDNO_SIZE" object="cache" /></Size>
									<Rqd>True</Rqd>
									<Value><mba:out name="CARDNO" object="cache" /></Value>
									<Style>Actext3</Style>
								</CARDNO>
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
						<Content>Mailing Address</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<MADDR>
					<Type>TextArea</Type>
					<Style>FBTextAreaSR</Style>
					<TRows>5</TRows>
					<TCols>80</TCols>
					<Size>150</Size>
					<Rqd>True</Rqd>		
				</MADDR>
			</List>
		</ComboList>
	</Combo1>

	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			
			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<BtnValue>Confirm</BtnValue>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
				</Confirm>

			</List>

		</ComboList>
	</ButtonCombo>

	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

</LinkCreditCard>