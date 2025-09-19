<%@ include file="CommonInclude.jsp" %>

<Android_AdhocTransfers_PaymentConfirmationDetails>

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

			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3> -->
			
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
<!--
	<Image1>
		<Type>Image</Type>
		<ImgSrc>step3_normal.png</ImgSrc>
		<AltText>Image</AltText>
		<DisplayStyle>IMG</DisplayStyle>
		<Style>ar_StepsStyles</Style>  change the style 
	</Image1>
-->
	<Display>
		<Type>Display</Type>
		<Content>Payment Confirmation Details</Content>
		<Style>FBJAmount</Style>
	</Display>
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
						<Content>Channel</Content>
						<Style>Display_Act2</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Address</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
				
	<Combo1>
			<Type>Combo</Type>
			<Style>
				combo1Style_Act</Style>
			<ComboList>
				<List>
					<NOTIFICATION_CHANNEL1>
						<Type>Options</Type>
						<TSize>100</TSize>
						<!-- <Rqd>True</Rqd> -->
						<Style>FBOptionDisplay2</Style>
						<Options>
							<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
							<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
						</Options>
					</NOTIFICATION_CHANNEL1>
				</List>
				<List>
					<xxxx>
						<Adderss>
						<NOTIFICATION_ADDRESS1>
							<Type>Text</Type>
							<PlaceHolder></PlaceHolder>
							<size>10</size>
							<Style>Actext3</Style>
						</NOTIFICATION_ADDRESS1>
						</Adderss>
					</xxxx>
				</List>
			</ComboList>
		</Combo1>
	
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>

	
	<Combo1>
		<Type>Combo</Type>
			<Style>
				combo1Style_Act</Style>
			<ComboList>
				<List>
					<NOTIFICATION_CHANNEL2>
						<Type>Options</Type>
						<TSize>100</TSize>
						<!-- <Rqd>True</Rqd> -->
						<Style>FBOptionDisplay2</Style>
						<Options>
							<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
							<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
						</Options>
					</NOTIFICATION_CHANNEL2>
				</List>
				<List>
					<xxxx>
						<Adderss>
						<NOTIFICATION_ADDRESS2>
							<Type>Text</Type>
							<PlaceHolder></PlaceHolder>
							<size>10</size>
							<Style>Actext3</Style>
						</NOTIFICATION_ADDRESS2>
						</Adderss>
					</xxxx>
				</List>
			</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
			<Style>
				combo1Style_Act</Style>
			<ComboList>
				<List>
					<NOTIFICATION_CHANNEL3>
						<Type>Options</Type>
						<TSize>100</TSize>
						<!-- <Rqd>True</Rqd> -->
						<Style>FBOptionDisplay2</Style>
						<Options>
							<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
							<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
						</Options>
					</NOTIFICATION_CHANNEL3>
				</List>
				<List>
					<xxxx>
						<Adderss>
						<NOTIFICATION_ADDRESS3>
							<Type>Text</Type>
							<PlaceHolder></PlaceHolder>
							<size>10</size>
							<Style>Actext3</Style>
						</NOTIFICATION_ADDRESS3>
						</Adderss>
					</xxxx>
				</List>
			</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
			<Style>
				combo1Style_Act</Style>
			<ComboList>
				<List>
					<NOTIFICATION_CHANNEL4>
						<Type>Options</Type>
						<TSize>100</TSize>
						<!-- <Rqd>True</Rqd> -->
						<Style>FBOptionDisplay2</Style>
						<Options>
							<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
							<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
						</Options>
					</NOTIFICATION_CHANNEL4>
				</List>
				<List>
					<xxxx>
						<Adderss>
						<NOTIFICATION_ADDRESS4>
							<Type>Text</Type>
							<PlaceHolder></PlaceHolder>
							<size>10</size>
							<Style>Actext3</Style>
						</NOTIFICATION_ADDRESS4>
						</Adderss>
					</xxxx>
				</List>
			</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
			<Style>
				combo1Style_Act</Style>
			<ComboList>
				<List>
					<NOTIFICATION_CHANNEL5>
						<Type>Options</Type>
						<TSize>100</TSize>
						<!-- <Rqd>True</Rqd> -->
						<Style>FBOptionDisplay2</Style>
						<Options>
							<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
							<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
						</Options>
					</NOTIFICATION_CHANNEL5>
				</List>
				<List>
					<xxxx>
						<Adderss>
						<NOTIFICATION_ADDRESS5>
							<Type>Text</Type>
							<PlaceHolder></PlaceHolder>
							<size>10</size>
							<Style>Actext3</Style>
						</NOTIFICATION_ADDRESS5>
						</Adderss>
					</xxxx>
				</List>
			</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>


	<Combo1>
		<Type>Combo</Type>
			<Style>
				combo1Style_Act</Style>
			<ComboList>
				<List>
					<NOTIFICATION_CHANNEL6>
						<Type>Options</Type>
						<TSize>100</TSize>
						<!-- <Rqd>True</Rqd> -->
						<Style>FBOptionDisplay2</Style>
						<Options>
							<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
							<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
						</Options>
					</NOTIFICATION_CHANNEL6>
				</List>
				<List>
					<xxxx>
						<Adderss>
						<NOTIFICATION_ADDRESS6>
							<Type>Text</Type>
							<PlaceHolder></PlaceHolder>
							<size>10</size>
							<Style>Actext3_Last</Style>
						</NOTIFICATION_ADDRESS6>
						</Adderss>
					</xxxx>
				</List>
			</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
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
				
				<ContinueTransactionRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
				</ContinueTransactionRq>
				
			</List>
		</ComboList>
	</ButtonCombo>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AdhocTransfers_PaymentConfirmationDetails>
