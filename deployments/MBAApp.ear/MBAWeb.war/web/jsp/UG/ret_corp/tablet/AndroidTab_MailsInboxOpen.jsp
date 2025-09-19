<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsInboxOpen" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

	<Panel id="help" styleclass="Transfers_Panel_Components_Help">
		<mba:Help/>
	</Panel>

	<Panel id="OpenHeading"  sepspacing="0" styleclass="Mails_Panel_Components_Header" >
						
		<Panel id="rightpanel"  styleclass="Mails_PNL_Left">
			
			<Button id="REPLY" name="REPLY" value="REPLY" bgimagesrc="primary_action_blue.png" styleclass="Mails_BTN_Prev" type="submit">
				<mba:message key="Mail.Reply"/>
			</Button>
						
			<Button id="MAIL_DELETE" name="MAIL_DELETE" value="MAIL_DELETE" bgimagesrc="secondary_action_grey.png" styleclass="Mails_BTN_DeleteRight" type="submit">
				<mba:message key="Mail.Delete"/>
			</Button>
		</Panel>

	</Panel>
					
	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	<Panel id="MailText" layout="vertical" styleclass="Mails_PNL_mail" vscrollable="true">
	
		<Panel id="From"  styleclass="Mails_Panel_Components">
			<Label id="from" styleclass="ACop_LBL_MailDetleft" >
				<mba:message key="Mail.FromC"/>
			</Label>
			<Label id="fromName" styleclass="ACop_LBL_MailDetleft_new" >
				${mailDetail.toID_Display}
			</Label>
		</Panel>
				
		<Panel id="To"  styleclass="Mails_Panel_Components">
			<Label id="from" styleclass="ACop_LBL_MailDetleft" >
				<mba:message key="Mail.ToC"/>
			</Label>
			<Label id="fromName" styleclass="ACop_LBL_MailDetleft_new">
				${mailDetail.fromID_Display}
			</Label>
		</Panel>
		
		<Panel id="Subject"  styleclass="Mails_Panel_Components">
			<Label id="from" styleclass="ACop_LBL_MailDetleft" >
				<mba:message key="Mail.SubjectC"/>
			</Label>
			<Label id="fromName" styleclass="ACop_LBL_MailDetleft_new"  >
				${mailDetail.mail.mailSubject}
			</Label>
		</Panel>
				
		<Panel id="MailContent" layout="vertical" styleclass="Mails_PNL_mailContent_new">
				
			<Label id="ACop_LBL_mailBody" styleclass="ACop_LBL_MailDetleft_new1" >
				${mailDetail.mailBody}
			</Label>
				
		</Panel>
		
		<Input type="text" id="MBOX_ID" name="MBOX_ID" value="${mailDetail.mail.mboxID}" hidden="1" />
				
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	</Panel>

	
	
</Viewcontainer>