<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_OpenSuccess>
<%@ include file="CommonHeader.jsp" %>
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
					<Type>Image</Type>
					<ImgSrc>backg20x20.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Open Fixed Deposit</Content>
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
	
	<Success>
		<Type>Display</Type>
		<Content>
				<mba:out name="SUCCESS_MESSAGE" object="cache" />
			</Content>
	</Success>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<c:set var="onlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ONLINE_FLAG']}" />
	<c:set var="offlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['OFFLINE_FLAG']}" />
	  <c:if test="${onlineflag=='Y'}">
	  	<c:if test="${offlineflag!='Y'}"> 
	   <c:if test="${requestScope['UI_CACHE_MANAGER'].cache['DEPOSIT_ACCOUNTNO']!=''}"> 
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Deposit Account No.</Content>
					<Style>BodytextCol3</Style>
				</Text>
			</List>
			<List>
				<DEPOSITACCOUNTNO>
					<Type>Display</Type>
					<Content><mba:out name="DEPOSIT_ACCOUNTNO" object="cache" /></Content>
					
					<Style>BodytextCol2</Style>
				</DEPOSITACCOUNTNO>
			</List>
		</ComboList>
	</Combo1>
	 
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
<Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Maturity Amount</Content>
					 <Style>BodytextCol3</Style> 
				</Text>
			</List>
			<List>
				<MATURITYAMOUNT>
					<Type>Display</Type>
					<Content><mba:out name="MATURITY_AMOUNT" object="cache" /></Content>
					
					 <Style>BodytextCol2</Style>
				</MATURITYAMOUNT>
			</List>
		</ComboList>
	</Combo2>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Maturity Date</Content>
					<Style>BodytextCol3</Style>
				</Text>
			</List>
			<List>
				<MATURITYDATE>
					<Type>Display</Type>
					<Content><mba:out name="MATURITY_DATE" object="cache" /></Content>
					
					<Style>BodytextCol2</Style>
				</MATURITYDATE>
			</List>
		</ComboList>
		
	</Combo3>
	</c:if>
	</c:if>
	</c:if>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
<SampleDivStart>
		<Type>DIVStart</Type>
		<Value>successLinkBar</Value>
	</SampleDivStart>
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</message>
	<SampleDivEnd>
		<Type>DIVEnd</Type>
	</SampleDivEnd>
	<MENU_ID id="RSREQ,CSREQ">
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Requests</Content>
		<Style>TabStyle</Style>
		<mba:url>newRequestsUrlRq</mba:url>		
	</MBMenuList>
	</MENU_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</FixedDeposit_OpenSuccess>