<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>



<Viewcontainer id="AndroidTab_SelfAuditDetails" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="Payment_PNL_Workflow"  sepspacing="0" vscrollable="true">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

<mba:choose>
<mba:when test="${empty(SelfAuditObject1)}">
</mba:when>
<mba:otherwise>
 <mba:forEach items="${SelfAuditObject1}" var="selfauditmap" varStatus="loop">

      <Panel id="Panel_selfauditdesc" styleclass="Selfaudit_PNL_date">
			<Label id="Label_serviceProv" styleclass="Audit_lable">${selfauditmap.key}</Label>

		</Panel>

  <mba:forEach items="${selfauditmap.value}" var="selfauditvo" varStatus="loop">
      <Panel id="Panel_selfauditdesc" styleclass="Selfaudit_PNL_time">
			<Label id="Label_audittime" styleclass="Audit_lable">${selfauditvo.actTime}</Label>

			
		</Panel>
		
		
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style"/>
		
		
	  <Panel id="Panel_selfauditdesc" styleclass="Selfaudit_PNL_date">
			<Label id="Label_serviceProv" styleclass="Audit_lable"><mba:message key="More.SelfAuditing.Label.Desc"/></Label>

			<Label id="Label_serviceProvVal" styleclass="ACop_LBL_accDetRightTransfer">
				${selfauditvo.actDesc} 
			</Label>
		</Panel>

		<Panel id="Panel_datarec" styleclass="Selfaudit_PNL_date">
			<Label id="Label_rechargeMode" styleclass="Audit_lable">
				<mba:message key="More.SelfAuditing.Label.DataRec"/>
			</Label>

			<Label id="Label_rechargeModeVal" styleclass="ACop_LBL_accDetRightTransfer">
				${selfauditvo.recData}
			</Label>
		</Panel>
		</mba:forEach>
	</mba:forEach>
	
</mba:otherwise>
</mba:choose>

		
			
			 <Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="LoginButtonPwd" name="LoginButtonPwd" type="button" value="ButtonOK" anchor="AndroidTab_SelfAuditDateEnquiry&amp;CLICKED=SLFAUDIT" bgimagesrc="primary_action_blue.png" styleclass="Transfer_BlueButton_Ok">
				<mba:message key="SECURITYQuestions.button.ok"/>
			</Button>
		</Panel>
	
				
	
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
</Viewcontainer>