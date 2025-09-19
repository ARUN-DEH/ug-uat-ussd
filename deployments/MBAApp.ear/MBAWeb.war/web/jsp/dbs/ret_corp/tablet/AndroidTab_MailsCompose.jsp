<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsCompose" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              
		<%@include file="AndroidTab_Header.jsp" %>  
	
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@include file="AndroidTab_QuickLinks.jsp" %>           
		
			
			<Panel id="AcMails_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				
				<%@ include file="AndroidTab_MailsButton.jsp" %>  
				

				<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
							<mba:Help/>
				</Panel>

				<Panel id="MailText" layout="vertical" styleclass="Mails_PNL_mail">
					
					<Panel id="OpenHeading"  sepspacing="0" styleclass="Mails_Panel_Components_Header" >

						<Button id="SEND_MAIL" name="SEND_MAIL" value="SEND_MAIL" styleclass="Mails_BTN_SendRight" bgimagesrc="primary_action_blue.png" type="submit" >
							<mba:message key="Mail.SendMail"/>
						</Button>
						
					</Panel>
	
				<Panel id="To"  styleclass="Mails_Panel_Components">
					<Label id="from" styleclass="ACop_LBL_MailDetleft" >
						<mba:message key="Mail.ToC"/>
					</Label>
					
					<Select id="TO_ID" name="TO_ID" placeholder="Select" viewmode="picker" styleclass="Mails_Dropdown_ServiceBig">
						<mba:forEach items="${cm.cache['TO_LIST']}" var="cocd" varStatus="position">
		                		<mba:set var="mail"><mbaParams:value key="TO_ID"/></mba:set>
		                		<Option value="<mba:out value="${cocd.code}"/>"
		                			<mba:if test="${position.index==0}">
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${cocd.description}"/></Option>
	        	    	</mba:forEach>  
					</Select>
				</Panel>
				
				<Panel id="Date"  styleclass="Mails_Panel_Components">
					<Label id="date" styleclass="ACop_LBL_MailDetleft" >
						<mba:message key="Mail.DateC"/>
					</Label>
					
					<Label id="date" styleclass="ACop_LBL_MailDetleft_new"  >
						<mba:out name="DATE_DISPLAY" object="cache"/>
					</Label>
				</Panel>
				
				<Panel id="Sub"  styleclass="Mails_Panel_Components">
					<Label id="from" styleclass="ACop_LBL_MailDetleft" >
						<mba:message key="Mail.SubjectC"/>
					</Label>
					
					<Input id="SUBJECT" type="text" name="SUBJECT" styleclass="Mails_Text_SubjectBig" />
				</Panel>
				
				<Panel id="MailContentType" layout="vertical" styleclass="Mails_PNL_mailContent_new">
				
					<Input id="MAIL_BODY" name="MAIL_BODY" type="textarea"  styleclass="Mails_Text_ContentBig" />
				
				</Panel>
				
				
			</Panel>
			</Panel>
			</Panel>
		</Panel>
		</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>