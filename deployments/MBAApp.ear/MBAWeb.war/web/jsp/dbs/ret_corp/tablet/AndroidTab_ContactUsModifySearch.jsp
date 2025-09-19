<%@include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ContactUsModifySearch" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">



		<Panel id="ContactUS_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0" >
					
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
					
					<mba:if test="${empty(ValueObject4)}">
						<Label styleclass="ACop_LBL_accDetleft" left="4%" top="39%">
							<mba:message key="ContactUs.ErrorMsg"/>
						</Label>
					</mba:if>
			
				<mba:if test="${not empty(ValueObject4)}">
				
				 	 <Panel id="OpenHeading" sepspacing="0" styleclass="Contact_firstheading"  bgimagesrc="secondary_action_grey.png">
                                  <Label id="from" styleclass="ContactLBL_accDetleft" >
							<mba:message key="ContactUs.CurrentRegionLbl"/> : <mba:out name="selectedstateorregion" object="cache"/>
						</Label>	
						
				 	   <Panel id="Payment_PNL_Workflow" layout="horizontal" styleclass="Contact_secondheading" sepspacing="0"  >
                          <Button id="ModifySearch" name="ModifySearch" type="button" value="Login"  styleclass="Locate_BlueButton_Small"   bgimagesrc="primary_action_blue.png">
                                     	<mba:message key="ContactUs.ModifySearchLbl"/>
								<Events>
								<Event type="click" action="onbackkeypressed"/>
								</Events>
							</Button>
						</Panel>
					</Panel>
					
			
				<Table id="contactsTable" styleclass="Contact_TBL_Main">
				
			  <tHeader styleclass="AcopminiStmt_TBL_tHeader">

                    <Label id="HeaderLabel112" styleclass="Contact_LBL_tHeaderLbl1">
						<mba:message key="ContactUs.ContactsLbl"/>
					</Label>
					</tHeader>
	
				<mba:forEach 	items="${ValueObject4}" var="resultvo" >
				
				<tRow styleclass="Mails_Table_RowOne" >
				
					 <Panel layout="vertical" sepspacing="5">
                                         <Label id="HeaderLabel112" styleclass="Contact_label_right_tblPnlDtata">
							<mba:out value="${resultvo.name }: ${resultvo.contactNumber}"/>
						</Label>
						</Panel>
						
				</tRow>
				</mba:forEach>
			</Table>
			
			</mba:if>
			
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ContactUsModifySearch" hidden="1" />
				
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    	<mba:mbparam/>
			
			
		</Panel>
		
</Viewcontainer>