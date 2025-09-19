<%@ include file="CommonInclude.jsp" %>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>
<Stop_ScheduledRecurringTxnInstance>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<mba:choose>
			<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
			<Name>Stop Payment</Name>
			</mba:when>
			<mba:otherwise>
			<Name>Stop Transaction</Name>
			</mba:otherwise>
			</mba:choose>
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

			<Himg3>faq_btn_105.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<ListViews>
		<Type>ListView</Type>
		<Style>MainListStyle</Style>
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
									<Style>ListItem_style4_left</Style>
									<ComboList>

										<List>
											<Price>
												<Type>Display</Type>
												<mba:choose>
													<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
												<Content>Stop Complete Payment</Content>
												</mba:when>
													<mba:otherwise>
													<Content>Stop Complete Transaction</Content>
													</mba:otherwise>
												</mba:choose>
												<Style>StopPayment_text</Style>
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
												<Type>Image</Type>
												<ImgSrc>naarrowdown.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemTextStyleRight</Style>
											</Image1>
										</List>
									</ComboList>
								</Combo1>
							</List>
						</ComboList>
					</Combo1>
				</ListContent>
				<TargetUrl>Stop_ScheduledTxn_Submit&amp;StopSelect=C&amp;TXN_TYPE=<mba:out name="TXN_TYPE" object="cache" />&amp;FrequencyType=R&amp;UserType=<mba:out name="USER_TYPE" object="cache" scope="session"/>&amp;MB_TXN_TYPE=STOPTRANSACTION&amp;ROLE_DETAILS=</TargetUrl>
			</ListItem2>
			
			<ListItem2>
				<ListContent>
					<Combo1>
						<Type>Combo</Type>
						<Style>ListItem_style1</Style>
						<ComboList>


							<List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_left</Style>
									<ComboList>

										<List>
											<Price>
												<Type>Display</Type>
												<mba:choose>
													<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
												<Content>Stop Immediate Payment</Content>
												</mba:when>
													<mba:otherwise>
													<Content>Stop Immediate Transaction</Content>
													</mba:otherwise>
												</mba:choose>
												<Style>StopPayment_text</Style>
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
												<Type>Image</Type>
												<ImgSrc>naarrowdown.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemTextStyleRight</Style>
											</Image1>
										</List>
									</ComboList>
								</Combo1>
							</List>
						</ComboList>
					</Combo1>
				</ListContent>
				<TargetUrl>Stop_ScheduledTxn_Submit&amp;StopSelect=I&amp;TXN_TYPE=<mba:out name="TXN_TYPE" object="cache" />&amp;FrequencyType=R&amp;UserType=<mba:out name="USER_TYPE" object="cache" scope="session"/>&amp;MB_TXN_TYPE=STOPTRANSACTION&amp;ROLE_DETAILS=</TargetUrl>
			</ListItem2>
			

		</List>
	</ListViews>
	<Line>
		<Type>LineBreak</Type>
	</Line>





</Stop_ScheduledRecurringTxnInstance>