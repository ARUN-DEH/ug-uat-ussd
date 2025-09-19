<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_OpenShift" layout="vertical" styleSheet="test">
   	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
	         <%@ include file="AB_Header_Shift.jsp"%>
			<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			     <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				 </Label>
			</Panel>
	        <Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
        			<Panel bgColor="#CD5637" halign="center" id="LPanel" layout="Horizontal" styleClass="TransactionPanelStyle_1">
                        <Label fontStyle="bold" id="HeaderLabel112" left="4%" styleClass="LabelChangePin">
		            		  <fmt:message key="Shift.Open.Shift"/>
                        </Label>
        			</Panel>
	        		<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
			         	<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					    	<mbaParams:value key="SUCCESS_MESSAGE"/> 
                        </Label>
                    </Panel>
					<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="43%" width="100%">
			           	<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				             	  <fmt:message key="Shift.Number"/>
                        </Label>
                        <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
						    <mba:out value="${ValueObject10.shiftId}"/>
                        </Label>
                	</Panel>
		            <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="55%" width="100%">
				         <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					           	  <fmt:message key="Shift.Opened.at"/>
                         </Label>
                         <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					          <mba:out value="${ValueObject10.dateTime}"/>
                         </Label>
                    </Panel>
		      		<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="67%" width="100%">
				         <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
			            		  <fmt:message key="Shift.Opened.by"/>
                         </Label>
                         <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
				               <mba:out value="${ValueObject10.userName}"/>
                         </Label>
		            </Panel>
                	<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="79%" width="100%">
			           	<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					           	  <fmt:message key="Shift.Role"/>
                        </Label>
                        <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
				               <mba:out value="${ValueObject10.userRole}"/>
                        </Label>
                    </Panel>
				    <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
			              <Button value="Ok" type="submit" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%">
		                		<fmt:message key="Button.OK"/>
                          </Button>
                           <Button value="Cancel" type="button" bgColor="#BDBDBD" fontColor="#B9B9B9" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" styleClass="Button_all_cancel" valign="middle" width="15%">
			                 	<fmt:message key="Button.Cancel"/>
                           </Button> 
                    </Panel>
		    </Panel>
		</Panel>
    <mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</ViewContainer>