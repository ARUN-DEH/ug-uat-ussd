<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="cache"></mba:set>

<Viewcontainer id="AndroidTab_PaymentViewMMID" layout="vertical" bgimagesrc="fb_login_bg.png">

<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_ImmPaymentSubmenu.jsp" %>
			 	
		<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

                <%@include file="AndroidTab_PaymentImpsButtonPanel.jsp" %>

	<Panel id="Payment_PNL_Workflow" layout="vertical" sepspacing="0" vscrollable="true" styleclass="RightMainPaneL_Style" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
	<mba:choose>	
		<mba:when test="${not empty(cacheManager.cache['accountids'])}"> 

		<Panel id="MMID" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MMID" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.MMID"/></Label>

			<Label id="Payment_LBL_MMID_VAL" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="MMID" object="cache"/>
			</Label>
		</Panel>
		
		<Panel id="Account" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_ACC_ID" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.Account_Number"/></Label>

			<Label id="Payment_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${cm.cache['AcctID']}" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="Mobile" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MOB_NUMber" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.Mobile_Number"/></Label>

			<Label id="Payment_LBL_MOBILE_NUMBER" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="MobileNo" object="cache"/>
			</Label>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24" layout="horizontal" >
			<Button id="Deregister" name="Deregister"  type="submit" value="Login" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png" >
				<mba:message key="IMPSTransfer.Deregister"/>
			</Button>
			<Button id="OK" name="OK" type="button" value="Login" anchor="AndroidTab_PaymentIFSC&amp;menuId=IMPSFT" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="IMPSManageBenf.Ok"/>
			</Button>
		</Panel>
	 </mba:when>
	       	 <mba:otherwise>
	       	  <Panel styleclass="Transfers_Panel_Components" layout="horizontal" >
						 <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="IMPSTransfer.No_Accounts_Registered"/></Label>
			</Panel>
	       	 </mba:otherwise>
	       	 </mba:choose>
	<Input type="text" id="account" name= "account" value="${account}" hidden="1" />
	</Panel>
	</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>