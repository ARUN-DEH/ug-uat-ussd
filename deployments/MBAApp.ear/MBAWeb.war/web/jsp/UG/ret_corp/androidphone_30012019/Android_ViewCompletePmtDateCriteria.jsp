<%@ include file="CommonInclude.jsp" %>
<Android_ViewCompletePmtDateCriteria>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Payment Details</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink</Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink</Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>


			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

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
						<Content>From </Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content><mba:out name="FROM_DISPLAY" object="cache" entity="ACCOUNTID"/></Content>
						<Style>New_Display_Act1</Style>
					</Display>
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
						<Content>To </Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
			<!-- masking removed during CR33  --> <!-- 1024 recon -->
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content><mba:out name="TO_DISPLAY" object="cache"/></Content>
						<Style>New_Display_Act1</Style>
					</Display>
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
						<Content>Date </Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>


				<xxxx>
					<TXN_DATE_FROM>
						<Type>Date</Type>
						<PlaceHolder></PlaceHolder>
						<Style>ActextSmall2</Style>

					</TXN_DATE_FROM>
				</xxxx>
			</List>

			<List>
				<xxxx>
					<TXN_DATE_TO>
						<Type>Date</Type>
						<PlaceHolder></PlaceHolder>
						<Size>35</Size>
						<Style>ActextSmall2</Style>
					</TXN_DATE_TO>
				</xxxx>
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
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button_grey</Style>
					<OnClick>Android_PaymentMenu</OnClick>
				</CancelRq>
			</List>
			<List>
				<CompletePmtReq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Go</Value>
					<Style>FBGobuttonAcc_blue</Style>					
				</CompletePmtReq>
			</List>

		</ComboList>
	</ButtonCombo>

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
</Android_ViewCompletePmtDateCriteria>