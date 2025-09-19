
<%@ include file="CommonInclude.jsp" %>


<LocationSearchResult>

<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
					
			</List>
				<List>
			<message>
		<Type>Display</Type>
		<Content><mba:out name="SearchFor" object="cache" /> Location</Content>
		<Style>headerText</Style>
	</message>	
			</List>
			<mba:Help/>
		</ComboList>
	</Combo1>	
	 
<mba:choose>
                          <mba:when test="${empty(ValueObject10)}">
                        <Step1>
                                                            <Type>Display</Type>
                                                            <Content>No <mba:out name="SearchFor" object="cache" /> found</Content>
                                                            <Style>BodyText</Style>
                        </Step1> 
                          </mba:when>  
                          <mba:otherwise>
                          
                       
                         <OperatingTime border="1">
                  <Type>Table</Type>
                  <Style>AccountsDisplayTableStyle</Style>
                  <OperatingTimeHeader>
                        <Type>THeader</Type>                       
                        
                        <Column1>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>Sl.No</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column1>
                        <Column2>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>Postal Address</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column2>
                        
                        <mba:if test="${ATM_BRANCH_SEARCH eq 'NEARBY'}">
                        
                            <Column3>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>Distance (<mba:out name="Distance_Metric" object="cache" />)</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column3>
                        
                        </mba:if>
                         
                         <mba:if test="${SearchFor eq 'BRANCH'}">
                        <Column4>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>LINK</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column4>
                         </mba:if>  
                         
                          <mba:if test="${SearchFor eq 'ATM'}">
                          <mba:if test="${ATM_BRANCH_SEARCH ne 'NEARBY'}">
                        <Column4>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>LINK</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column4>
                         </mba:if>  
                         </mba:if>         
                        
                        
                  </OperatingTimeHeader>
               <mba:forEach items="${ValueObject10}" var="ziplist" varStatus="position">
                        <OperatingTimeList>
                              <Column1>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ziplist.MSerialNo}"/> </Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                                  
                              </Column1>
                              <Column2>
                                   <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ziplist.MPostalAddress}"/> </Content>
                                          <Style>BodyText</Style>                                          
                                    </acc2>                                   
                                 </Column2>
                                 
                               <mba:if test="${ATM_BRANCH_SEARCH eq 'NEARBY'}">
                               <Column3>                               		 
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ziplist.MDistance}"/> </Content>
                                          <Style>BodyText</Style>
                                    </acc2>                                    
                              </Column3>                                     
                              </mba:if>    
                                    
                              <mba:if test="${SearchFor eq 'BRANCH'}">
                                
                                   <Column4>  
                                     <acc3>
                                        <Type>HyperlinkDisplay</Type>
                                        <Content>View Details</Content>
                                         <mba:url>viewDetails&amp;branch_code=<mba:out value="${ziplist.MBranchCode}"/>&amp;index=<mba:out value="${position.index}"/></mba:url>
                                         <Style>Bodytext</Style>
                                    </acc3>
                                   </Column4>
                                     </mba:if> 
 
                                    
                                    <mba:if test="${SearchFor eq 'ATM'}">
                                    <mba:if test="${ATM_BRANCH_SEARCH ne 'NEARBY'}">		
                                     <Column4>							   
                                     <SiteMap>
                                           <Type>HyperlinkDisplay</Type>
                                           <Content>View Map</Content>                                           
                                           <mba:url>viewMap&amp;index=<mba:out value="${position.index}"/></mba:url>                                                                                      
                                           <Style>Bodytext</Style>
                                      </SiteMap>  
                                      </Column4>	                                     
                                     </mba:if>
                                 	</mba:if>
                                   
                        </OperatingTimeList>
                      
                              </mba:forEach>
                                </OperatingTime>
				</mba:otherwise>
                                               
</mba:choose>

	
          
     <helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocationSearchResult</Content>
	</helpPage>       
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>

</LocationSearchResult>
