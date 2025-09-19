<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Broadcast>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Broadcast Message</Name>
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
			
			<Himg1>Mail_Home.png</Himg1>
			<Hlink1>Mails_Menu</Hlink1>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>
		</Data>
	</HeaderCustom>

	<mba:choose>
		<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
			<DivDataType>
				<Type>DIVStart</Type>
				<Style>FBConfirmationDiv</Style>
				<Value>DivDataType</Value>
			</DivDataType>
			
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>
			
				<List>
					<Display>
						<Type>CenterDisplay</Type>
						<Content><mba:out name="NO_MAILS_MSG" object="cache"/></Content>
						<Style>FBretDisp1_new</Style>
					</Display>
				</List>
				
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>

			<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
		</mba:when>
		<mba:otherwise>
			<ListViews>
				<Type>ListView</Type>
				<Style>MainListStyle</Style>
				<List>
					<mba:forEach items="${cm.cache['BROADCAST_LIST']}" var="mail">
					<ListItem1>
						<ListContent>
							<Combo1>
								<Type>Combo</Type>
								<Style>locateUs_ListView</Style>
								<ComboList>
									<List>
										<Combo1>
											<Type>Combo</Type>
											<Style>ListItem_style4_left_105</Style>
											<ComboList>
												<List>
													<Price>
														<Type>Display</Type>
														<Content><mba:out value="${mail.mailSubject}"/></Content>
														<Style>locateUs_left1</Style>
													</Price>
												</List>
											</ComboList>
										</Combo1>
									</List>
		
									<List>
										<Combo1>
											<Type>Combo</Type>
											<Style>ListItem_style4_right_105</Style>
											<ComboList>
												<List>
													<Price>
														<Type>Display</Type>
														<Content><mba:out value="${mail.mailDate}"/></Content>
														<Style>locateUs_right1</Style>
													</Price>
												</List>
												<List>
													
												</List>
											</ComboList>
										</Combo1>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>locateUs_arrow</Style>
												<ComboList>
													<List>
														<Image1>
															<Type>Image</Type>
															<ImgSrc>naarrowdown.png</ImgSrc>
															<AltText>Image</AltText>
															<DisplayStyle>IMG</DisplayStyle>
															<Style>ListItem_style4_right_105img</Style>
														</Image1>
													</List>
												</ComboList>
											</Combo1>
										</List>
									</List>
									<List>
										<Line>
											<Type>Line</Type>
											<Style>FBret_line</Style>
										</Line>
									</List>
								</ComboList>
							</Combo1>
						</ListContent>
						<TargetUrl>Mails_Broadcast_Detail&amp;MBOX_ID=<mba:out value="${mail.mboxID}"/></TargetUrl>
					</ListItem1>
				</mba:forEach>
			</List>
		</ListViews>
	</mba:otherwise>
	</mba:choose>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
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

</Mails_Broadcast>