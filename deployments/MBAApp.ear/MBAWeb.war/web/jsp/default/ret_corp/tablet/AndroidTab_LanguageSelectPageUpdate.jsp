<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_LanguageSelectPageUpdate" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

    
    
                    
                   	<mba:set var="bankDetails1" value="${cm.cache['BANKID_LANGUAGES']}"/> 
                   	<mba:set var="bankID" value="${cm.cache['BANK_IDX']}"/>	
                                      
                    <Panel id="LANGUAGEID"  layout="horizontal" styleclass="Transfers_Panel_Components" sepspacing="0">
                        
                        <Label styleclass="ACop_LBL_accDetleft" width="100"><mba:message key="NonQuickLinkLI.Language"/></Label>
                        
                        
                        <Select id="LANGUAGE_ID" viewmode="picker"  styleclass="Transfers_Dropdown_TransferBig">
                            <Option value=""><mba:message key="Transfer.SelectOptions.SelectLabel"/></Option>
                            <mba:forEach items="${bankDetails1}" var="bankDetails1" varStatus="rowCounter">
					 			<mba:if test="${bankID eq bankDetails1.key}">
					 				<mba:forEach items="${bankDetails1.value.langArray}" var="langDetails" varStatus="position">
					 				<Option value="<mba:out value="${langDetails.languageCode}"/>"><mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)
                            			</Option>
					 				</mba:forEach>
					 			</mba:if>
					 		</mba:forEach> 
                            
                        </Select>
                        
                        
                        
                    </Panel>
                    
                    
                    
                    

</Viewcontainer>
