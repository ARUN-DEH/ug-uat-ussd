<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsBroadcastDetail" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
		<Panel id="OpenHeading" layout="horizontal" sepspacing="0" styleclass="Mails_Panel_Components_Header" >

		</Panel>
					
			<mba:set var="mail" value="${cm.cache['MAIL_DETAIL']}"/>
					
			<Panel id="MailText" layout="vertical" styleclass="Mails_PNL_mail">
				
				<Panel id="From"  styleclass="Mails_Panel_Components">
					<Label id="from" styleclass="ACop_LBL_MailDetleft" >
						<mba:message key="Mail.FromC"/>
					</Label>
					
					<Label id="fromName" styleclass="ACop_LBL_MailDetleft_new" >
						${mail.fromID}
					</Label>
				</Panel>
				
				<Panel id="Date"  styleclass="Mails_Panel_Components">
					<Label id="from" styleclass="ACop_LBL_MailDetleft" >
						<mba:message key="Mail.DateC"/>
					</Label>
					<Label id="fromName" styleclass="ACop_LBL_MailDetleft_new">
						${mail.dateTime}
					</Label>
				</Panel>
				
				<Panel id="Subject"  styleclass="Mails_Panel_Components">
					<Label id="from" styleclass="ACop_LBL_MailDetleft" >
						<mba:message key="Mail.SubjectC"/>
					</Label>
					
					<Label id="fromName" styleclass="ACop_LBL_MailDetleft_new"  >
						${mail.subject}
					</Label>
				</Panel>
				
			</Panel>
				
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<mba:mbparam/>
			
		</Panel>

</Viewcontainer>