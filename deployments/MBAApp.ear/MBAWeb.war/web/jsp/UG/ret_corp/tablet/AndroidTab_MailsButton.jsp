<Panel id="AcMails_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
	
	<mba:choose>
		<mba:when test="${CLICKED eq 'MAILINBOX'}">
			<Button id="MailsAc_BTN_inbox" name="MailsAc_BTN_inbox" anchor="AndroidTab_MailsInboxDetailURLRq&amp;menuId=MINBOX&amp;CLICKED=MAILINBOX" styleclass="ButtonPaneLBTN_Style11" type="button">
				<mba:message key="Mail.Inbox"/><mba:if test="${cm.cache['INBOX_LIST_UNREAD_COUNT'] ne '0'}"> (<mba:out object="cache" name="INBOX_LIST_UNREAD_COUNT"/>)</mba:if>
			</Button>		
        </mba:when>        
        <mba:otherwise>
        	<Button id="MailsAc_BTN_inbox" name="MailsAc_BTN_inbox" anchor="AndroidTab_MailsInboxDetailURLRq&amp;menuId=MINBOX&amp;CLICKED=MAILINBOX" styleclass="ButtonPaneLBTN_Style1" type="button">
				<mba:message key="Mail.Inbox"/> <mba:if test="${cm.cache['INBOX_LIST_UNREAD_COUNT'] ne '0'}"> (<mba:out object="cache" name="INBOX_LIST_UNREAD_COUNT"/>)</mba:if>
			</Button>
        </mba:otherwise>
   </mba:choose>
   
   	<mba:choose>
		<mba:when test="${CLICKED eq 'MAILCOMPOSE'}">		
			<Button id="MailsAc_BTN_compose" name="MailsAc_BTN_compose" styleclass="ButtonPaneLBTN_Style21" type="button" anchor="AndroidTab_MailsComposeBTNURLRq&amp;menuId=MCOMP">
				<mba:message key="Mail.Compose"/>
			</Button>		
        </mba:when>        
        <mba:otherwise>
			<Button id="MailsAc_BTN_compose" name="MailsAc_BTN_compose" styleclass="ButtonPaneLBTN_Style2" type="button" anchor="AndroidTab_MailsComposeBTNURLRq&amp;menuId=MCOMP">
				<mba:message key="Mail.Compose"/>
			</Button>        
		</mba:otherwise>
   </mba:choose> 					
		
   	<mba:choose>
		<mba:when test="${CLICKED eq 'MAILSENT'}">
			<Button id="ServiceAc_BTN_sent" name="ServiceAc_BTN_sent" styleclass="ButtonPaneLBTN_Style31" type="button" anchor="AndroidTab_MailsSentBTNURLRq&amp;menuId=MSENT">
				<mba:message key="Mail.SentMail"/>
			</Button>
        </mba:when>        
        <mba:otherwise>
			<Button id="ServiceAc_BTN_sent" name="ServiceAc_BTN_sent" styleclass="ButtonPaneLBTN_Style3" type="button" anchor="AndroidTab_MailsSentBTNURLRq&amp;menuId=MSENT">
				<mba:message key="Mail.SentMail"/>
			</Button>
		</mba:otherwise>
   </mba:choose> 					
	
   	<mba:choose>
		<mba:when test="${CLICKED eq 'MAILTRASH'}">
			<Button id="ServiceAc_BTN_trash" name="ServiceAc_BTN_trash" styleclass="ButtonPaneLBTN_Style41" type="button" anchor="AndroidTab_MailsTrashBTNURLRq&amp;menuId=MTRASH" >
				<mba:message key="Mail.TrashMail"/>
			</Button>
        </mba:when>        
        <mba:otherwise>
			<Button id="ServiceAc_BTN_trash" name="ServiceAc_BTN_trash" styleclass="ButtonPaneLBTN_Style4" type="button" anchor="AndroidTab_MailsTrashBTNURLRq&amp;menuId=MTRASH" >
				<mba:message key="Mail.TrashMail"/>
			</Button>
		</mba:otherwise>
   </mba:choose>
					
   	<mba:choose>
		<mba:when test="${CLICKED eq 'MAILBROADCAST'}">
			<Button id="ServiceAc_BTN_Broadcast" name="ServiceAc_BTN_Broadcast" styleclass="ButtonPaneLBTN_Style51" type="button" anchor="AndroidTab_MailsBroadcastBTNURLRq&amp;menuId=MBROM" >
				<mba:message key="Mail.BroadcastMessages"/>
			</Button>
        </mba:when>        
        <mba:otherwise>
			<Button id="ServiceAc_BTN_Broadcast" name="ServiceAc_BTN_Broadcast" styleclass="ButtonPaneLBTN_Style5" type="button" anchor="AndroidTab_MailsBroadcastBTNURLRq&amp;menuId=MBROM" >
				<mba:message key="Mail.BroadcastMessages"/>
			</Button>
		</mba:otherwise>
   </mba:choose>	
				
</Panel>


