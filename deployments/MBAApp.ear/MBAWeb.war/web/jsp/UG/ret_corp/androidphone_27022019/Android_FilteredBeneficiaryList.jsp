<%@ include file="CommonInclude.jsp" %>
<Android_FilteredBeneficiaryList>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Beneficiary</Name>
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
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<Line>
		<Type>LineBreak</Type>
	</Line>

	<ListViews>

		<mba:forEach items="${ValueObject4}" var="benfList"> 

			<List>
				<ListItem2>
					<ListContent>
						<Combo1>
							<Type>Combo</Type>
							<Style>ListItem_style1</Style>
							<ComboList>
								<List>
									<Combo1>
										<Type>Combo</Type>
										<Style>ListItem_style4_left_3B</Style>
										<ComboList>
											<List>
												<Price>
													<Type>HyperlinkDisplay</Type>
													<Content><mba:out value="${benfList.beneficiaryNickName}" /></Content>
													<Style>ListItemTextStyle1_new</Style>
													<URL>Android_RegisteredBeneficiaryDetails&amp;position=${benfList.index}</URL>
												</Price>
											</List>
											<List>
												<Price>
													<Type>HyperlinkDisplay</Type>
													<Content><mba:out value="${benfList.beneficiaryAccountNumber}" entity="ACCOUNTID" /> <mba:out value="${benfList.beneficiaryAccountCurrency}" /></Content>
													<Style>ListItemTextStyle2_new</Style>
													<URL>Android_RegisteredBeneficiaryDetails&amp;position=${benfList.index}</URL>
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
											<List>
												<Image1>
													<Type>ImageLink</Type>
													<ImgSrc>naarrowdown.png</ImgSrc>
													<AltText>Image</AltText>
													<DisplayStyle>IMG</DisplayStyle>
													<Style>ListItemTextStyleRight</Style>
													<URL>Android_RegisteredBeneficiaryDetails&amp;position=${benfList.index}</URL>
												</Image1>
											</List>
										</ComboList>
									</Combo1>
								</List>
							</ComboList>
						</Combo1>
					</ListContent>
				</ListItem2>
			</List>
		</mba:forEach>
	</ListViews>

	<Line>
		<Type>LineBreak</Type>
	</Line>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data><BackRqd>Y</BackRqd></Data>
	</Back>
	
</Android_FilteredBeneficiaryList>