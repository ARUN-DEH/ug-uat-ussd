<%@ include file="CommonInclude.jsp" %>

<DisplayRuleListStopTxn>
	<HeaderCustom>

		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name><mba:out value="${HEADER}"/></Name>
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

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>


				<List>
					<ChkBoxCol>
						<Type>Display</Type>
						<Content>Select an Approval rule</Content>
						<Style>page1</Style>
					</ChkBoxCol>
				</List>
		
<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<mba:forEach items="${WFRULE}" var="rule" varStatus="position">

	<ListViews>
		<Type>ListView</Type>
		<Style>MainListStyle</Style>
		<List>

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
											<RULEAUTHORITY>
												<Type>Display</Type>
												<Content><mba:out value="${rule.ruleAuthority}"/></Content>
												<Style>locateUs_left</Style>
											</RULEAUTHORITY>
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
				<TargetUrl>DisplayRoleDetailsStopTxn&amp;WFRULEINDEX=<mba:out value="${position.index}"/>&amp;LOOK_UP_COUNT=<mba:out value="${rule.noOfApprovers}"/>&amp;ROLE_DETAILS=</TargetUrl>
			</ListItem1>
						
			</List>
		
			</ListViews>
			</mba:forEach>
			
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



</DisplayRuleListStopTxn>