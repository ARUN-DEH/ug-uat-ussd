<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_ServiceStatementRequestContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_DetailContainer" >
				<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
				</Panel>

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="Acc_Num" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_Accnum" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.ServiceStatReq.AccNbrLbl"/>
			</Label>
			<Label id="AccountID" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:set var="acct" value="${cm.cache['SelectedAccountNo']}"/>
					<mba:out value="${acct}" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="frequency" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_frequency" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.ServiceStatReq.FreqLbl"/>
			</Label>

			<Label id="StatementFreq" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="SelectedFreq" object="cache"/>
			</Label>
		</Panel>
					
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_date" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.ServiceStatReq.StmtDateLbl"/>
			</Label>
			<Label id="TXN_DATE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="userEnteredDate" object="cache"/>
			</Label>
		</Panel>
					
		<Panel id="DispatchMode" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_dispatchmode" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.ServiceStatReq.DispModeLbl"/>
			</Label>
			<Label id="Dispatch" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="SelectedDispacth" object="cache"/>
			</Label>
		</Panel>
			
		<Panel id="email" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_email" styleclass="ACop_LBL_accDetleft">
				<mba:message key="ServiceReq.ServiceStatReq.EmailLbl"/>
			</Label>
			<Label id="Email" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Email" object="cache"/>
			</Label>
		</Panel>
			
		<mba:authorization/>


		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			<Button id="ButtonCancel1" name="ButtonCancel1" type="button" bgimagesrc="secondary_action_grey.png" value="ButtonCancel1" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="ServiceReq.ServiceStatReq.BtnModify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			<Button id="ButtonConfirm" name="ButtonConfirm" type="submit" value="ButtonConfirm" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ServiceReq.ServiceStatReq.BtnSubmit"/> 
			</Button>
		</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceStatementRequestContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>			
		
	</Panel>
	
	
</Viewcontainer>