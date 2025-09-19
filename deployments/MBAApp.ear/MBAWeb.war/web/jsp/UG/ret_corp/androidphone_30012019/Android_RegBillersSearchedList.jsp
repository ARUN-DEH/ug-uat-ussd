<%@ include file="CommonInclude.jsp" %>
<Android_RegBillersSearchedList>


	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Biller</Name>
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

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<ListViews>
		<Type>ListView</Type>
		<Style>MainListStyleSmall</Style>
		
		<List>
        <mba:forEach items="${ValueObject4}" var="regBillers">
			<ListItem2>
				<ListContent>
					<Combo1>
						<Type>Combo</Type>
						<Style>ListItem_style1</Style>
						<ComboList>
							<!--<List>
								<Image1>
									<Type>ImageLink</Type>
									<ImgSrc>menu_myacc.png</ImgSrc>
									<AltText>Image</AltText>
									<DisplayStyle>IMG</DisplayStyle>
									<Style>ListItemImageStyle_left</Style>
									<URL>Android_RegBillerDetails&amp;ValueObject10=${regBillers.index}</URL>
								</Image1>
							</List>

							--><List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_left_105_85</Style>
									<ComboList>

										<List>
											<Price>
												<Type>Display</Type>
												<Content><mba:out value="${regBillers.billerNickName}"/></Content>
												<Style>ListItemTextStyle1_new</Style>
												<!--<URL>Android_RegBillerDetails&amp;ValueObject10=${regBillers.index}</URL>
											--></Price>
										</List>
										<List>
											<Price>
												<Type>Display</Type>
												<Content><mba:out value="${regBillers.billerName}"/></Content>
												<Style>ListItemTextStyle1_new</Style>
												<!--<URL>Android_RegBillerDetails&amp;ValueObject10=${regBillers.index}</URL>
											--></Price>
										</List>
									</ComboList>
								</Combo1>
							</List>
							<List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_right</Style>
									<ComboList>
										<List>
											<Image1>
												<Type>Image</Type>
												<ImgSrc>naarrowdown.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemTextStyleRight</Style>
												<!--<URL>Android_RegBillerDetails&amp;ValueObject10=${regBillers.index}</URL>
											--></Image1>
										</List>
									</ComboList>
								</Combo1>
							</List>
						</ComboList>
					</Combo1>
				</ListContent>
				<TargetUrl>Android_RegBillerDetails&amp;ValueObject10=${regBillers.index}</TargetUrl>
			
			</ListItem2>
	</mba:forEach>
		</List>
	</ListViews>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<!--<Arrow1>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Close</Value>
		<Style>Akh_footertext4</Style>

		<OnClick>Android_RegBillersList</OnClick>
	</Arrow1>

	-->
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_RegBillersSearchedList>