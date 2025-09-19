<%@ include file="CommonInclude.jsp" %>

<Android_AdhocTransfers_TransactionSuccess>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Adhoc Transfer</Name>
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


		<Combo1>
		<Type>Combo</Type>
		<Style>Act_MessageDisplay</Style>
		<ComboList>
		</ComboList>
	</Combo1>
			<!-- <List>
				<Image1>
					<Type>Image</Type>
					<ImgSrc></ImgSrc>
					<AltText></AltText>
					<DisplayStyle>IMG</DisplayStyle>
					<Style>FBretimgstyleft</Style>
					<ScaleFactor>.5</ScaleFactor>
				</Image1>
			</List> -->
			<List>
				<Display>
					<Type>CenterDisplay</Type>
					<Content>${ValueObject7}</Content>
					<Style>FBretDisp1_new</Style>
					<!-- <Style>FBConfirmationMsgDisp</Style> -->
				</Display>
			</List>
			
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
			<LineBreak1>
				<Type>LineBreak</Type>
			</LineBreak1>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<MakeAnotherPaymentRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Make Another Transfer</Value>
					<Style>ar_myFBSubmit</Style>
					<OnClick>Android_AdhocTransfers_BeneficiaryDetails</OnClick>
				</MakeAnotherPaymentRq>
	
			</List>
			<List>
				<TransactionDoneRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBretOKbutton_Left</Style>	
					<OnClick>Android_TransactionMenu</OnClick>				
				</TransactionDoneRq>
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
                        <BackRqd>N</BackRqd>
                        <ToastMessage>Back disabled</ToastMessage>
              </Data>        
    </Back>
</Android_AdhocTransfers_TransactionSuccess>
