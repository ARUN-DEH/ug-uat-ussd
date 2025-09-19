<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceCreditCardChangeLimitDetail" layout="vertical" bgimagesrc="fb_login_bg.png" >
       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
			<%@include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
		                  
		<%@include file="AndroidTab_QuickLinks.jsp" %>			
			<!-- Submenus -->
			<%@ include file="AndroidTab_ServiceSubmenu.jsp" %> 
							
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<!-- Button Panel -->
				<%@ include file="AndroidTab_ServiceCreditCardButtonPanel.jsp" %> 
				
				<!-- Right Panel bottom -->
				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
			
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>
			
				<Panel id="ReportLostCard" styleclass="Transfers_Panel_Components">
					<Label id="lblChangelimit" styleclass="ACop_LBL_ServiceHeading">
						<mba:message key="ServiceReq.CCChangeLimit.LBLChangeLimit"/>
					</Label>
				</Panel>
			
				<Panel id="CardNo" styleclass="Transfers_Panel_Components">
					<Label id="LBLCreditCardNbr" styleclass="ACop_LBL_accDetleft">
						<mba:message key="ServiceReq.CCLinkCard.LBLCreditCardNbr"/>
					</Label>
					<Select id="CARDNO" name="CARDNO" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
						<mba:forEach items="${ValueObject4}" var="accounts">
			              		<mba:set var="cr"><mbaParams:value key="CrCardNo"/></mba:set>
			              		<Option value="<mba:out value="${accounts.accId}" />|<mba:out value="${accounts.accountIndex}" />"
			              			<mba:if test='${cr eq accounts.cardNo}'>
									selected="1"
								</mba:if>	
			  	            	><mba:out value="${accounts.accId}" entity="CREDITCARDNO"/></Option>
			     	    		</mba:forEach>   
					</Select>
				</Panel>
			
				<Panel id="newLimit" styleclass="Transfers_Panel_Components">
						<Label id="lblNewLimit" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCChangeLimit.LBLNewLimit"/>
						</Label>
						<Input id="NEWLIMIT" name="NEWLIMIT" value="<mba:out name="NEWLIMIT" object="cache" />" 
									size="<mba:out name="LIMIT_SIZE" object="cache" />" 
									type="number" placeholder="0.0" styleclass="BP_Text_right_Transfer" />
					</Panel>
					
				<Panel id="Remarks" styleclass="Transfers_Panel_Components">
					<Label id="lblRemarks" styleclass="ACop_LBL_accDetleft">
					<mba:message key="TransferSingle.RemarksLabel"/>
					</Label>
					<Input id="REMARKS" name="REMARKS" type="text"  size="<mba:out name="REMARKS_SIZE" object="cache" />" styleclass="BP_Text_right_Transfer" />
				</Panel>
						
				<Panel id="line" styleclass="Transfers_Panel_Components">
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
				</Panel>
			
				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
					<Button id="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ServiceCCChangeLimitBTNURLRq&amp;menuId=CHCRDL&amp;RequestId=CCL" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ServiceReq.ServiceStatReq.BtnReset"/>
					</Button>
					<Button id="Confirm" name="Confirm" type="submit" value="Confirm" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="ServiceReq.ServiceStatReq.BtnContinue"/>
					</Button>
				</Panel>
			</Panel>
		</Panel>
	</Panel>	
</Panel>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam/>

</Viewcontainer>