<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_PaymentRegMMID" layout="vertical" bgimagesrc="fb_login_bg.png">

 

<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_ImmPaymentSubmenu.jsp" %>
			 	
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

                <%@include file="AndroidTab_PaymentImpsButtonPanel.jsp" %>	

				<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					
					              <mba:choose>
								<mba:when test="${empty(ValueObject1)}">
					
					            <Panel styleclass="Transfers_Panel_Components" layout="horizontal" >
								  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="IMPSTransfer.All_Accounts_Registered"/></Label>
								</Panel>
					
					</mba:when>
					<mba:otherwise>
						
						<Panel id="from" styleclass="Transfers_Panel_Components">
											<Label id="Payment_LBL_ACC_Number" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.Account_Number"/></Label>
					
												<Select id="account" name="account" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
												<mba:forEach items="${ValueObject1}" var="accountsFilteredIMPS" varStatus="position">                		
						                		<Option value="<mba:out value="${accountsFilteredIMPS.accountNumber}"/>|<mba:out value="${accountsFilteredIMPS.accountType}"/>|<mba:out value="${accountsFilteredIMPS.bankCode}"/>|<mba:out value="${accountsFilteredIMPS.branchCode}"/>|<mba:out value="${accountsFilteredIMPS.currencyCode}"/>"
						                			<mba:if test="${position.index==0}">
														selected="1"
													</mba:if>	
						    	            	><mba:out value="${accountsFilteredIMPS.accountNumber}" entity="ACCOUNTID"/></Option>
						        	    		</mba:forEach>  
											</Select>
										</Panel>
					
										<Panel id="line" styleclass="Transfers_Panel_Components">
											<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
										</Panel>
					
										<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
											<Button id="ResetReg" name="ResetReg" type="button"  value="Login" anchor="AndroidTab_PaymentRegMMID&amp;menuId=RGMMID" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
											<mba:message key="IMPSManageBenf.Reset"/>	
											</Button>
											<Button id="ContinueButton" name="ContinueButton" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
											<mba:message key="IMPSTransfer.Register"/>
											</Button>
										</Panel>
						
					</mba:otherwise>
</mba:choose>

	</Panel>
	</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>