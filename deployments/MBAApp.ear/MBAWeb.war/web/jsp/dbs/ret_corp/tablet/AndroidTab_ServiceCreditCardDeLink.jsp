<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceCreditCardDeLink" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

				<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="ReportLostCard" styleclass="Transfers_Panel_Components">
						<Label id="LBLDeLinkCard" styleclass="ACop_LBL_ServiceHeading">
							<mba:message key="ServiceReq.CCDeLinkCard.LBLDeLinkCard"/>							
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

					<Panel id="mailAddr" styleclass="Transfers_Panel_Components">
						<Label id="LBLMailingAdd" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ServiceReq.CCApplyCard.LBLMailingAdd"/>
						</Label>
						
						<Input id="REMARKS" name="REMARKS" type="textarea" maxlength="50" styleclass="BP_Text_right_ServiceBig" />
					</Panel>

					
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>


				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
					<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ServiceCreditCardDeLinkBTNURLRq&amp;menuId=DLCCRE" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ServiceReq.ServiceStatReq.BtnReset"/>
					</Button>
					<Button id="Confirm" name="Confirm" type="submit" value="Confirm" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="ServiceReq.ServiceStatReq.BtnContinue"/>
					</Button>
				</Panel>
				<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceCreditCardDeLink" hidden="1" />
			<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
			<mba:mbparam/>
			
		</Panel>	
</Viewcontainer>