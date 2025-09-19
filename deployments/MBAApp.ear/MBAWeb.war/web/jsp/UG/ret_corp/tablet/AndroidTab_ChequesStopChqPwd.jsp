<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<c:set var="ACCT" value="${requestScope['UI_CACHE_MANAGER'].cache['SELECT_ID']}" />
<Viewcontainer id="AndroidTab_ChequesStopChqPwd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Cheques.StopChequeConf.FromAccount"/></Label>
            <mba:set var="account" value="${cm.cache['SELECTED_ACCT']}"></mba:set>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${ValueObject1[ACCT].accountNumber}" entity="ACCOUNTID"/>
			</Label>

		</Panel>
		
<mba:choose>
		<mba:when test="${cm.cache['ChequeNoFrom'] eq '' or cm.cache['ChequeNoFrom'] eq null}">
		
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Cheques.StopChequeConf.StopSingleCheque"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:message key="Cheques.StopChequeConf.StopSingleCheque"/>
			</Label>


		</Panel>
		
		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Cheques.StopChequeConf.ChequeNumber"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="CHEQUENO" object="cache" />
			</Label>

		</Panel>
</mba:when>
	
	<mba:otherwise>
		<Panel id="chqno" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Cheques.StopChequeConf.ChequeNumber"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="ChequeNoStart" object="cache" /> <mba:message key="Cheques.StopCheque.To"/> <mba:out name="ChequeNoEnd" object="cache" />
			</Label>
			</Panel>
</mba:otherwise>
</mba:choose>
		

		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Cheques.StopCheque.Reason"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REASON_CODE_DISPLAY" object="cache" />
			</Label>

		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>


		<mba:authorization/>

		

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			layout="horizontal" >
			<Button id="ModifyCheque" type="button" value="Login"
				  bgimagesrc="secondary_action_grey.png"
				styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Cheques.StopChequeConf.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			
			<Button id="SubmitCheque" name="SubmitCheque" type="submit" value="Login"
				 bgimagesrc="primary_action_blue.png"
				styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="Cheques.ChqBkReq.BtnSubmit"/>
			</Button>
			
			
		</Panel>
			
        <Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ChequesStopChqPwd" hidden="1" />
		<Input type="text" id="SELECT_ID" name="SELECT_ID" value="<mba:out name="SELECT_ID" object="cache"/>" hidden="1" />
		<Input type="text" id="ChequeTypeSelection" name="ChequeTypeSelection" value="<mba:out name="ChequeTypeRadio" object="cache"/>" hidden="1" />
		<Input type="number" id="ChequeNoFrom" name="ChequeNoFrom" value="<mba:out name="ChequeNoStart" object="cache"/>" hidden="1" />
		<Input type="number" id="ChequeNoTo" name="ChequeNoTo" value="<mba:out name="ChequeNoEnd" object="cache"/>" hidden="1" />
		<Input type="text" id="REASON_CODE" name="REASON_CODE" value="<mba:out name="REASON" object="cache"/>" hidden="1" />
		<Input type="number" id="CHEQUE_NUMBER" name="CHEQUE_NUMBER" value="<mba:out name="CHEQUENO" object="cache"/>" hidden="1" />
	
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	</Panel>

</Viewcontainer>
