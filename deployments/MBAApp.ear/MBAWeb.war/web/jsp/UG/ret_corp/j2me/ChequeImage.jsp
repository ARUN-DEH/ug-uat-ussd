<%@ include file="CommonInclude.jsp" %>
<ChequeImage>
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
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
					<DisplayType>Submit</DisplayType>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Cheque Image</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>

	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>SubBodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TextTo>
					<Type>Display</Type>
					<Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID" /></Content>
					<Style>BodytextCol2</Style>
				</TextTo>
			</List>
		</ComboList>
	</Combo1>
	
	<Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Cheque No.</Content>
					<Style>SubBodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TextTo>
					<Type>Display</Type>
					<mba:choose>
						<mba:when test="${empty(CHQ)}">
							<Content>${CHEQUE_NUMBER}</Content>
						</mba:when>
						<mba:otherwise>
							<Content>${ValueObject3[CHQ].chequeNumber}</Content>
						</mba:otherwise>
					</mba:choose>
					<Style>BodytextCol2</Style>
				</TextTo>
			</List>
		</ComboList>
	</Combo2>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
	
	<Image>
		<Type>Image</Type>
		<ImgSrc>${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CMSDOC_NAME}</ImgSrc>
		<AltText></AltText>
	</Image>
	
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ChequeImage</Content>
     </helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</ChequeImage>
