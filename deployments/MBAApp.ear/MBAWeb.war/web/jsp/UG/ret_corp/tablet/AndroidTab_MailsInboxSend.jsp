<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsInboxSend" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="MailText" layout="vertical" styleclass="Mails_PNL_mail">
		
			<Panel id="OpenHeading"  sepspacing="0" styleclass="Mails_Panel_Components_Header" >
						
				<Button id="SEND_MAIL" value="SEND_MAIL" name="SEND_MAIL" styleclass="Mails_BTN_SendRight" bgimagesrc="primary_action_blue.png" type="submit">
					<mba:message key="Mail.SendMail"/>
				</Button>
						
			</Panel>
			
			<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
			
			<Panel id="To"  styleclass="Mails_Panel_Components">
				<Label id="from" styleclass="ACop_LBL_MailDetleft" >
					<mba:message key="Mail.ToC"/>
				</Label>
				
				<Label id="from" styleclass="ACop_LBL_MailDetleft_new" >
					${mailDetail.toID_Display}
				</Label>
			</Panel>
			
			<Panel id="Subject"  styleclass="Mails_Panel_Components">
				<Label id="from" styleclass="ACop_LBL_MailDetleft" >
					<mba:message key="Mail.SubjectC"/>
				</Label>
				
				<Label id="from" styleclass="ACop_LBL_MailDetleft_new" >
					${mailDetail.mailViewSubject}
				</Label>
				
			</Panel>
			
			<Panel id="MailContentType" layout="vertical" styleclass="Mails_PNL_mailContent_new">							
				<Input id="MAIL_BODY_HISTORY" name="MAIL_BODY_HISTORY" type="textarea" value="From : ${mailDetail.mail.fromID}&#10;Subject : ${mailDetail.mail.mailSubject}&#10;Date : ${mailDetail.mail.mailDate}&#10;&#10;${mailDetail.mailBody}"  styleclass="Mails_Text_ContentBig" />				
			</Panel>
		
				<Input id="FOLDER_IDS" name="FOLDER_IDS" type="text" value="${mailDetail.mail.folderIDS}" styleclass="Mails_Text_ContentBig" hidden="1"/>
				<Input id="TO_ID" name="TO_ID" type="text" value="${mailDetail.toID_View}" styleclass="Mails_Text_ContentBig" hidden="1"/>
				<Input id="SUBJECT" name="SUBJECT" type="text" value="${mailDetail.mailViewSubject}" styleclass="Mails_Text_ContentBig" hidden="1"/>
				<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_MailsInboxSend" hidden="1" />
		</Panel>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	</Panel>

</Viewcontainer>