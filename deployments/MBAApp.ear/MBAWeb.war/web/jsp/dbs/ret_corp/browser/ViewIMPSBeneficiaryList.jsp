<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="mbafn" uri="/mbafns.tld" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${mbafn:getLangId(requestScope['UI_CACHE_MANAGER'])}" />
<fmt:setBundle basename="conf.addbillermessages" var="addbillermessages" />
<fmt:message bundle="${addbillermessages}" key="search.notfound" var="notfoundmessage"></fmt:message>

<ViewIMPSBeneficiaryList>
	<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Manage Beneficiary</Content>
					<Style>headerText</Style>
				</Step1>
			</List>


			<List>
				<LogOut>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>

			<mba:Help />
			<mba:favorite/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
	<line7>
		<Type>LineBreak</Type>
	</line7>

	<Combo2>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<HomeOtherBank>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Style>RequestTabs</Style>
					<Value>Home/Other Bank</Value>
					<BtnValue>HomeOtherBank</BtnValue>
					<ValidationEnabled>False</ValidationEnabled>
				</HomeOtherBank>
			</List>

			<List>
				<IMPS>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Style>RequestTabsMain</Style>
					<Value>IMPS</Value>
					<BtnValue>IMPS</BtnValue>
					<ValidationEnabled>False</ValidationEnabled>
				</IMPS>
			</List>
		</ComboList>
	</Combo2>

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<mba:choose>
		<mba:when test="${empty(ValueObject3)}">
			<Text>
				<Type>CenterDisplay</Type>
				<Style>ErrorText</Style>
				<Content>No IMPS Beneficiaries registered</Content>
			</Text>
		</mba:when>

		<mba:otherwise>

			<Combo2>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<searchName>
							<Type>Text</Type>
							<Title>Beneficiary Nick Name </Title>
							<PlaceHolder>Nick Name</PlaceHolder>
							<Value>${param.searchName}</Value>
							<Style>Actext3_new</Style>
						</searchName>
					</List>

					<List>
						<Search>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Search</Value>
							<BtnValue>Search</BtnValue>
							<Style>selectButton</Style>
						</Search>
					</List>
				</ComboList>
			</Combo2>

			<Line>
				<Type>LineBreak</Type>
			</Line>

			<Header>
				<Type>Display</Type>
				<Content>List of Imps Beneficiaries</Content>
				<Style>Bodytext</Style>
			</Header>
			<Line>
				<Type>LineBreak</Type>
			</Line>

			<DisplayTable border="0">
				<Type>Table</Type>
				<Style>AccountsDisplayTableStyle</Style>
				<BNF_TD_HEAD>
					<Type>THeader</Type>
					<Column1>
						<Style>counterPartyColumn1</Style>
						<RULEAUTHORITY_ARRAY>
							<Type>Display</Type>
							<Content></Content>

						</RULEAUTHORITY_ARRAY>
					</Column1>
					<Column2>
						<Style>counterPartyColumn2</Style>
						<RULEAUTHORITY_ARRAY>
							<Type>Display</Type>
							<Content>BENF ID</Content>

						</RULEAUTHORITY_ARRAY>
					</Column2>

					<Column3>
						<Style>counterPartyColumn2</Style>
						<BNFName>
							<Type>Display</Type>
							<Content>NICK NAME</Content>
						</BNFName>
					</Column3>
				</BNF_TD_HEAD>
			</DisplayTable>

			<CounterpartyDisplayTable border="0">
				<Type>Table</Type>
				<Style>AccountsDisplayTableStyle</Style>

				<c:forEach items="${ValueObject3}" var="benfOriginal" varStatus="i">

					<RULE_DATA>
						<Column1>
							<Style>counterPartyColumn1</Style>
							<IMPS_BENF>
								<Type>RadioButton</Type>
								<Rqd>True</Rqd>
								<Options>
									<mba:set var="firstIndex" value="0"></mba:set>
									<Option>
										<Content></Content>
										<Value>${i.index}</Value>
										<mba:choose>
											<mba:when test="${i.index eq firstIndex}">
												<Checked>1</Checked>
											</mba:when>
										</mba:choose>
									</Option>
								</Options>
							</IMPS_BENF>
						</Column1>

						<Column2>
							<Style>counterPartyColumn2</Style>
							<BNFID>
								<Type>Display</Type>
								<Content>${benfOriginal.bnfid}</Content>
							</BNFID>
						</Column2>
						<Column3>
							<Style>counterPartyColumn2</Style>
							<BNFName>
								<Type>Display</Type>
								<Content>${benfOriginal.benNickName}</Content>
							</BNFName>
						</Column3>
					</RULE_DATA>

				</c:forEach>

			</CounterpartyDisplayTable>

			<linebreak>
				<Type>LineBreak</Type>
			</linebreak>
			<linebreak>
				<Type>LineBreak</Type>
			</linebreak>

			<Combo2>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<BtnViewIMPSBenf>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>View</Value>
							<Style>selectButton</Style>
						</BtnViewIMPSBenf>
					</List>

					<List>
						<Space>
							<Type>Space</Type>
				<Value>&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160</Value>
						</Space>
					</List>
					<List>
						<BtnEditIMPSBenf>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Edit</Value>
							<Style>selectButton</Style>
						</BtnEditIMPSBenf>
					</List>

					<List>
						<Space>
							<Type>Space</Type>
				<Value>&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160</Value>
						</Space>
					</List>

					<List>
						<BtnDeleteIMPSBenf>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Delete</Value>
							<Style>selectButton</Style>
						</BtnDeleteIMPSBenf>
					</List>
				</ComboList>
			</Combo2>

		</mba:otherwise>
	</mba:choose>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</ViewIMPSBeneficiaryList>