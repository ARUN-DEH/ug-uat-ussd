<!-- MBK_009.8 : Trandetails enhancement - Browser-J2ME-BB - Start -->
<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<CCTranDetailsRq>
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
				<BackTD>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</BackTD>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Transaction Details</Content>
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

			<mba:Help/>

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


	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TRANSACTION_DATE>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject6[TRAN_VAL].txnDate}"/></Content>
					<Style>BodytextCol2</Style>
				</TRANSACTION_DATE>
			</List>
		</ComboList>
	</Combo1>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Value Date</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<VALUE_DATE>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject6[TRAN_VAL].valueDate}"/></Content>
					<Style>BodytextCol2</Style>
				</VALUE_DATE>
			</List>
		</ComboList>
	</Combo2>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Description</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TRANSACTION_REMARKS>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject6[TRAN_VAL].txnRemarks}"/></Content>
					<Style>BodytextCol2</Style>
				</TRANSACTION_REMARKS>
			</List>
		</ComboList>
	</Combo3>

		<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo4>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AMOUNT>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject6[TRAN_VAL].billingAmount}"/></Content>
					<mba:set var="amountTypeCR" value="CR"></mba:set>
					<mba:choose>
							<mba:when test="${ValueObject6[TRAN_VAL].txnTypeDesc eq amountTypeCR}">
							<Style>CrTextBrowser</Style>
						</mba:when>
					</mba:choose>
					<mba:set var="amountTypeDR" value="DR"></mba:set>
					<mba:choose>
						<mba:when test="${ValueObject6[TRAN_VAL].txnTypeDesc eq amountTypeDR}">
							<Style>DrTextBrowser</Style>
							</mba:when>
					</mba:choose>
				</AMOUNT>
			</List>
		</ComboList>
	</Combo4>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

		<Combo5>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Transaction Type</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TRANSACTION_CATEGORY>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject6[TRAN_VAL].txnType}"/></Content>
					<Style>BodytextCol2</Style>
				</TRANSACTION_CATEGORY>
			</List>
		</ComboList>
	</Combo5>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Transaction Id</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TRANSACTION_ID>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject6[TRAN_VAL].txnNo}"/></Content>
					<Style>BodytextCol2</Style>
				</TRANSACTION_ID>
			</List>
		</ComboList>
	</Combo6>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo7>
		<Type>Combo</Type>
		<ComboList>
			<mba:set var="index" value="0"></mba:set>
			<mba:choose>
				<mba:when test="${TRAN_VAL gt index}">
					<List>
						<Prev>
							<Type>HyperlinkDisplay</Type>
							<Content>Prev</Content>
							<mba:url>CCTranDetailsRq&amp;TRAN_VAL=${TRAN_VAL-1}</mba:url>
							<Style>Bodytext</Style>
						</Prev>
					</List>
				</mba:when>
			</mba:choose>

			<mba:choose>
				<mba:when test="${TRAN_VAL lt fn:length(ValueObject6)-1}">
					<List>
						<Next>
							<Type>HyperlinkDisplay</Type>
							<Content>Next</Content>
							<mba:url>CCTranDetailsRq&amp;TRAN_VAL=${TRAN_VAL+1}</mba:url>
							<Style>Bodytext</Style>
						</Next>
					</List>
				</mba:when>
			</mba:choose>
		</ComboList>
	</Combo7>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<helpPage>
      	<Type>HiddenDisplay</Type>
      	<Content>TranDetails</Content>
    </helpPage>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>

	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</CCTranDetailsRq>
<!-- MBK_009.8 : Trandetails enhancement - Browser-J2ME-BB - End -->