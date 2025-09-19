<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="Service"  value="${requestScope['UI_CACHE_MANAGER'].cache['ServiceProvider']}" />
<c:set var="Mode"  value="${requestScope['UI_CACHE_MANAGER'].cache['RechargeMode']}" />
<c:set var="CCircle"  value="${requestScope['UI_CACHE_MANAGER'].cache['Circle']}" />
<c:set var="Account"  value="${requestScope['UI_CACHE_MANAGER'].cache['DebitAcc']}" />
<c:set var="delim" value="|" scope="request"></c:set>

<Viewcontainer id="AndroidTab_MobileRechargePswd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="Payment_PNL_Workflow"  sepspacing="0">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="MobileNum" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="VAS.MobileRecharge.MobileNumber"/></Label>

			<Label id="Label_mobNumVal" styleclass="ACop_LBL_accDetRightTransfer">
				${param.Mobno }
			</Label>
		</Panel>
		
		<Panel id="serviceprovider" styleclass="Transfers_Panel_Components">
			<Label id="Label_serviceProv" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="VAS.MobileRecharge.ServiceProvider"/></Label>

			<Label id="Label_serviceProvVal" styleclass="ACop_LBL_accDetRightTransfer">
				${fn:split(Service,delim)[0] } 
			</Label>
		</Panel>

		<Panel id="rechargeMode" styleclass="Transfers_Panel_Components">
			<Label id="Label_rechargeMode" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="VAS.MobileRecharge.RechargeMode"/>
			</Label>

			<Label id="Label_rechargeModeVal" styleclass="ACop_LBL_accDetRightTransfer">
				${fn:split(Mode,delim)[0] }
			</Label>
		</Panel>

		<Panel id="circle" styleclass="Transfers_Panel_Components">
			<Label id="Label_Circle"  styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="VAS.MobileRecharge.Circle"/>
			</Label>

			<Label id="Lable_Circleval" styleclass="ACop_LBL_accDetRightTransfer">
				${fn:split(CCircle,delim)[0] }
			</Label>
		</Panel>
		
		<Panel id="debitaccount" styleclass="Transfers_Panel_Components">
			<Label id="Label_debitacc"  styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="VAS.MobileRecharge.DebitAccount"/>
			</Label>

			<Label id="Label_debitaccVal" styleclass="ACop_LBL_accDetRightTransfer">
				${fn:split(Account,delim)[0] }
			</Label>
		</Panel>
		
			<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label id="Label_amount"  styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="VAS.MobileRecharge.Amount"/>
			</Label>

			<Label id="Label_amountVal" styleclass="ACop_LBL_accDetRightTransfer">
				${param.ENTRY_AMT}
			</Label>
		</Panel>
		
<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style"/>
		</Panel>

		<mba:authorization/>
		
		

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24" layout="horizontal" >
			
			<Button id="Modify" name="Modify" type="button" value="Login" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="VAS.MobileRecharge.ModifyButton"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			<Button id="SubmitRecharge" name="SubmitRecharge" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="VAS.MobileRecharge.SubmitButton"/>
			</Button>
		</Panel>
	<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_MobileRechargePswd" hidden="1" />	
				
	</Panel>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>