<%@ include file="CommonInclude.jsp" %>

<Android_NearByATMBranchList>
<HeaderCustom>

		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Location Search</Name>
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

			<Himg2>search.png</Himg2>
			<Hlink2>AndroidAdvancedSearchURL</Hlink2>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
	
	
	<Column1>
		<Combo>
			<Type>Combo</Type>
			<Style>FB_TableHead</Style>
			<Comlolist>
				<List>
					<ChkBoxCol>
						<Type>Display</Type>						
						<Content>Current Location : <mba:out name="CURRENT_LOCATION" object="cache"/></Content>
						<Style>litegray</Style>
					</ChkBoxCol>
				</List>
			</Comlolist>
		</Combo>
	</Column1>

	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment2</Style>
		<Segments>
			<Segment>
				<Title>Branch</Title>
				<Selected>1</Selected>
				<mba:set var="noOfBranches" value="0"></mba:set>
				
				
				
				<ListViews>
					<Type>ListView</Type>
					<Style>MainListStyle</Style>
					<List>
					<mba:forEach items="${ValueObject1}" var="branch" varStatus="index">
					<mba:set var="noOfBranches" value="${noOfBranches+1}"></mba:set>
						<ListItem1>
							<ListContent>
								<Combo1>
									<Type>Combo</Type>
									<Style>locateUs_ListView</Style>
									<ComboList>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>ListItem_style4_left_3B</Style>
												<ComboList>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${branch.MBankName}"/></Content>
															<Style>locateUs_left</Style>
														</Price>
													</List>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${branch.MArea}"/>,<mba:out value="${branch.MCity}"/></Content>
															<Style>locateUs_left1</Style>
														</Price>
													</List>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${branch.MState}"/>,<mba:out value="${branch.MZipCode}"/>, Distance: <mba:out value="${branch.MDistance}"/> <mba:out name="Distance_Metric" object="cache" /></Content>
															<Style>locateUs_left1</Style>
														</Price>
													</List>
													<List>
														<ViewBranch>
															<Type>HyperlinkDisplay</Type>
															<Content>View Details</Content>
															<Style>Column11</Style>
															<URL>Android_BranchViewDetailsURL&amp;branch_code=${branch.MBranchCode}&amp;branch_position=${index.index}</URL>
														</ViewBranch>
													</List>												 		
												</ComboList>
											</Combo1>
										</List> 								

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
															<Style>ListItemTextStyleRight_3B</Style>
														</Image1>
													</List>
												</ComboList>
											</Combo1>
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
							<TargetUrl>AndroidMapViewURL&amp;type=B&amp;position=${index.index}</TargetUrl>
						</ListItem1>
						</mba:forEach>
					</List>
				</ListViews>
				
				<mba:choose>
				<mba:when test="${noOfBranches eq 0}">
				<LineBreak>
				<Type>LineBreak</Type>
				</LineBreak>
				<Display>
				<Type>Display</Type>
				<Content>No Branches found Near By</Content>
		</Display>
		</mba:when>
				</mba:choose>
			</Segment>

			<Segment>
				<Title>ATM</Title>
				<Selected>2</Selected>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<Combo1>
					<Type>Combo</Type>
					<Style>locateUs_combo</Style>
					<ComboList>
						<List>
							<xxxx>
								<Image1>
									<Type>Image</Type>
									<ImgSrc>blue_atm_icon.png</ImgSrc>
									<AltText>Image</AltText>
									<DisplayStyle>IMG</DisplayStyle>
									<Style>ListItemTextStyleRight_3B</Style>
								</Image1>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Cheques>
									<Type>Display</Type>
									<Content>Home ATM</Content>
									<Style>Actext3text_locateUs</Style>
								</Cheques>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<Image1>
									<Type>Image</Type>
									<ImgSrc>red_atm.png</ImgSrc>
									<AltText>Image</AltText>
									<DisplayStyle>IMG</DisplayStyle>
									<Style>ListItemTextStyleRight_3B</Style>
								</Image1>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Cheques>
									<Type>Display</Type>
									<Content>Other ATM</Content>
									<Style>Actext3text_locateUs</Style>
								</Cheques>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				
			
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<ListViews>
					<Type>ListView</Type>
					<Style>MainListStyle</Style>
					<List>
					<mba:set var="noOfATMs" value="0"></mba:set>
				
				<mba:forEach items="${ValueObject2}" var="atm"  varStatus="index">
				<mba:set var="noOfATMs" value="${noOfATMs+1}"></mba:set>
						<ListItem1>
							<ListContent>
								<Combo1>
									<Type>Combo</Type>
									<Style>locateUs_ListView</Style>
									<ComboList>

										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>ListItem_style4_left_3B</Style>
												<ComboList>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${atm.MBankName}"/></Content>
															<Style>locateUs_left</Style>
														</Price>
													</List>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${atm.MArea}"/>,<mba:out value="${atm.MCity}"/></Content>
															<Style>locateUs_left1</Style>
														</Price>
													</List>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${atm.MState}"/>,<mba:out value="${atm.MZipCode}"/>, Distance: <mba:out value="${atm.MDistance}"/> <mba:out name="Distance_Metric" object="cache" /></Content>
															<Style>locateUs_left1</Style>
														</Price>
													</List>
												</ComboList>
											</Combo1>
										</List>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>locateUs_image</Style>
												<ComboList>
													<List>
														<Image1>
															<Type>Image</Type>
															<mba:choose>
																<mba:when test="${atm.MSubType eq 'H' && atm.MType eq 'ATM'}">
																		<ImgSrc>blue_atm_icon.png</ImgSrc>
																</mba:when>																	
																<mba:when test="${atm.MSubType eq 'A'}">
																		<ImgSrc>red_atm.png</ImgSrc>
																</mba:when>
															</mba:choose>
															<DisplayStyle>IMG</DisplayStyle>
															<Style>locateUs_image</Style>
														</Image1>
													</List>
												</ComboList>
											</Combo1>
										</List>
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
															<Style>ListItemTextStyleRight_3B</Style>
														</Image1>
													</List>
												</ComboList>
											</Combo1>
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
							<TargetUrl>AndroidMapViewURL&amp;type=A&amp;position=${index.index}</TargetUrl>
						</ListItem1>
						</mba:forEach>
					</List>
				</ListViews>
				
				<mba:choose>
				<mba:when test="${noOfATMs eq 0}">
				<LineBreak>
				<Type>LineBreak</Type>
				</LineBreak>
				<Display>
				<Type>Display</Type>
				<Content>No ATMs found Near By</Content>
		</Display>
		</mba:when>
				</mba:choose>

			</Segment>
		</Segments>
	</SegmentTag>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_NearByATMBranchList>