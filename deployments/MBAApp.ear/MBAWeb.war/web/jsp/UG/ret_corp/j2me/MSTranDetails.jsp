<%@ include file="CommonInclude.jsp" %>

<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<MSTranDetailsRq>
	<jsp:include page="CommonHeader.jsp"></jsp:include>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<mba:if test="${cm.cache['MAIN_ACCOUNT_TYPE'] eq 'OPR'}"> 
				<__GOTOPAGE__getMiniStatRq>
				</mba:if>
				
				<mba:if test="${cm.cache['MAIN_ACCOUNT_TYPE'] ne 'OPR'}"> 
				<__GOTOPAGE__DepLoanMiniAccIDSelectRq>
				</mba:if>
				
					<Type>Button</Type>
					<BtnValue>Back</BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				<mba:if test="${cm.cache['MAIN_ACCOUNT_TYPE'] eq 'OPR'}"> 
				</__GOTOPAGE__getMiniStatRq>
				</mba:if>
				<mba:if test="${cm.cache['MAIN_ACCOUNT_TYPE'] ne 'OPR'}"> 
				</__GOTOPAGE__DepLoanMiniAccIDSelectRq>
				</mba:if>
				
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
					<BtnValue>Logout</BtnValue>
					<Value>Logout</Value>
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
					<BtnValue>Home</BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		</ComboList>
	</Combo1>


	<Combo0>
		<Type>Combo</Type>
		<ComboList>
			<mba:set var="index" value="0"></mba:set>
			<mba:choose>
				<mba:when test="${TRAN_VAL gt index}">
					<List>
						<Prev>
							<Type>HyperlinkDisplay</Type>
							<Content>Prev</Content>
							<mba:url>MSTranDetailsRq&amp;TRAN_VAL=${TRAN_VAL - 1}</mba:url>
							<Style>Bodytext</Style>
						</Prev>
					</List>
				</mba:when>
			</mba:choose>

			<mba:choose>
				<mba:when test="${TRAN_VAL lt fn:length(ValueObject1)-1}">
					<List>
						<Next>
							<Type>HyperlinkDisplay</Type>
							<Content>Next</Content>
							<mba:url>MSTranDetailsRq&amp;TRAN_VAL=${TRAN_VAL + 1}</mba:url>
							<Style>Bodytext</Style>
						</Next>
					</List>
				</mba:when>
			</mba:choose>
		</ComboList>
	</Combo0>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo1>
		<Text>
			<Type>Display</Type>
			<Content>Date</Content>
			<Style>BodytextCol1</Style>
		</Text>
	</Combo1>
	<Combo11>
		<TRANSACTION_DATE>
			<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[TRAN_VAL].transactionDate}"/></Content>
			<Style>BodytextCol2</Style>
		</TRANSACTION_DATE>
	</Combo11>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo2>
		<Text>
			<Type>Display</Type>
			<Content>Value Date</Content>
			<Style>BodytextCol1</Style>
		</Text>
	</Combo2>
	<Combo22>
		<VALUE_DATE>
			<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[TRAN_VAL].transactionDate}"/></Content>
			<Style>BodytextCol2</Style>
		</VALUE_DATE>
	</Combo22>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo3>
		<Text>
			<Type>Display</Type>
			<Content>Description</Content>
			<Style>BodytextCol1</Style>
		</Text>
	</Combo3>
	<Combo33>
 		<TRANSACTION_REMARKS>
			<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[TRAN_VAL].transactionRemarks}"/></Content>
			<Style>BodytextCol2</Style>
		</TRANSACTION_REMARKS>
	</Combo33>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo4>
		<Text>
			<Type>Display</Type>
			<Content>Amount</Content>
			<Style>BodytextCol1</Style>
		</Text>
	</Combo4>
	<Combo44>
		<AMOUNT>
			<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[TRAN_VAL].amount}"/></Content>
			<mba:set var="amountTypeCR" value="CR"></mba:set>
			<mba:choose>
					<mba:when test="${ValueObject1[TRAN_VAL].amountType eq amountTypeCR}">
					<Style>BodytextCol2Cr</Style>
				</mba:when>
			</mba:choose>
			<mba:set var="amountTypeDR" value="DR"></mba:set>
			<mba:choose>
				<mba:when test="${ValueObject1[TRAN_VAL].amountType eq amountTypeDR}">
					<Style>BodytextCol2Dr</Style>
					</mba:when>
			</mba:choose>
		</AMOUNT>
	</Combo44>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo5>
		<Text>
			<Type>Display</Type>
			<Content>Transaction Type</Content>
			<Style>BodytextCol1</Style>
		</Text>
	</Combo5>
	<Combo55>
		<TRANSACTION_CATEGORY>
			<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[TRAN_VAL].amountType}"/></Content>
			<Style>BodytextCol2</Style>
		</TRANSACTION_CATEGORY>
	</Combo55>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<mba:choose>
		<mba:when test="${not empty(ValueObject1[TRAN_VAL].instrumentId)}">
			<Combo6>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Instrument Id</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					
					
					<List>
						<INSTRUMENT_ID>
 							<Type>Display</Type>
							<Content><mba:out value="${ValueObject1[TRAN_VAL].instrumentId}"/></Content>
							<Style>BodytextCol2</Style>
 						</INSTRUMENT_ID>
					</List>
  					<List>
						
						<ChequeLink>
						<Type>HyperlinkDisplay</Type>
						<Content/>
						<mba:url>ChequeImage&amp;CHQ=NA&amp;CHEQUE_NUMBER=${ValueObject1[TRAN_VAL].instrumentId}</mba:url>
						<Style>chequeIcon</Style>
						</ChequeLink>
						
					</List>
 				</ComboList>
			</Combo6>
		</mba:when>
	</mba:choose>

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
	
</MSTranDetailsRq>
