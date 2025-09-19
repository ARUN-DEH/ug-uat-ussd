<%@ include file="CommonInclude.jsp" %>

<Android_AdhocPayments_ListBillers>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Select Biller</Name>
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


			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
<mba:favorite/>

			<mba:Help/>
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<!--<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	--><Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<searchImage>
				<ADHOC_SEARCH_BILLER>
					<Type>Text</Type>
					<Title></Title>
					<PlaceHolder>Name</PlaceHolder>
					<Style>Actext3</Style>
				</ADHOC_SEARCH_BILLER>
				</searchImage>
			</List>

			<List>
				<Button>
					<AdhocPaymentsSearchBillerRq >
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Go</Value>
					<Style>Actext5</Style>
					</AdhocPaymentsSearchBillerRq>
				</Button>
			</List>
		</ComboList>
	</Combo2>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<ListViews>
		<Type>ListView</Type>
		<Style>MainListStyle</Style>
		<List>
			<mba:forEach items="${ValueObject2}" var="billers" varStatus="position">
			<ListItem2>
				<ListContent>
					<Combo1>
						<Type>Combo</Type>
						<Style>ListItem_style1</Style>
						<ComboList>
							<List>
								<Image1>
									<Type>Image</Type>
									<ImgSrc>menu_myacc.png</ImgSrc>
									<AltText>Image</AltText>
									<DisplayStyle>IMG</DisplayStyle>
									<Style>ListItemImageStyle_left</Style>
								</Image1>
							</List>

							<List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_left</Style>
									<ComboList>
										<List>
											<Price>
												<Type>Display</Type>
												<Content><mba:out value="${billers.key}"/></Content>
												<Style>ListItemTextStyle1</Style>
											</Price>
										</List>
									</ComboList>
								</Combo1>
							</List>

							<List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_right</Style>
									<ComboList>
										<Image1>
											<Type>Image</Type>
											<ImgSrc>naarrowdown.png</ImgSrc>
											<AltText>Image</AltText>
											<DisplayStyle>IMG</DisplayStyle>
											<Style>ListItemTextStyleRight</Style>
										</Image1>
									</ComboList>
								</Combo1>
							</List>
						</ComboList>
					</Combo1>

				</ListContent>

				<TargetUrl>Android_AdhocPayments_InitiateTransaction&amp;ADHOC_BILLER=<mba:out value="${billers.key}"/>&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/></TargetUrl>
			</ListItem2>
			
			</mba:forEach>
			
		</List>
	</ListViews>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AdhocPayments_ListBillers>
