
<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>

<LocationSearchResult>

<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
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
			
			<mba:choose>
	
			<mba:when test="${loginstatus eq 'Y'}">
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		
	
			</mba:when>
			</mba:choose>
			<mba:Help/>
		</ComboList>
	</Combo1>
	
	  <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>

  <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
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
                        <mba:if test="${JavaScriptEnabled eq 'N'}">
                            <Column3>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>Distance (<mba:out name="Distance_Metric" object="cache" />)</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column3>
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
                                          <Content><mba:out value="${ziplist.MPostalAddress}"/>, </Content>
                                          <Style>BodyText</Style>
                                          
                                    </acc2>
                                     <mba:if test="${SearchFor eq 'BRANCH'}">
                                        <acc3>
                                        <Type>HyperlinkDisplay</Type>
                                                            <Content>View Details</Content>
                                                            <mba:url>viewDetails&amp;branch_code=<mba:out value="${ziplist.MBranchCode}"/>&amp;index=<mba:out value="${position.index}"/></mba:url>
                                                            <Style>Bodytext</Style>
                                    </acc3>
                                     </mba:if> 
                                    <mba:if test="${SearchFor eq 'ATM'}">
                                    <mba:if test="${ATM_BRANCH_SEARCH ne 'NEARBY'}">
                                     <SiteMap>
                                           <Type>HyperlinkDisplay</Type>
                                           <Content>View Map</Content>
                                           <mba:url>viewMap&amp;index=<mba:out value="${position.index}"/></mba:url>
                                           <Style>Bodytext</Style>
                                      </SiteMap>
                                     </mba:if>
                                 	</mba:if>
                              </Column2>
                              
                              
                               <Column3>
                               		 <mba:if test="${ATM_BRANCH_SEARCH eq 'NEARBY'}">
                               		 <mba:if test="${JavaScriptEnabled eq 'N'}">
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ziplist.MDistance}"/> </Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                                    </mba:if>
                                    </mba:if> 
                                    
                              </Column3>
                                    
                                   
                                   
                        </OperatingTimeList>
                      
                              </mba:forEach>
                                </OperatingTime>
				</mba:otherwise>
                                               
</mba:choose>
          
          <__JS_ENCRYPT_KEY__>
	  		<Type>HiddenDisplay</Type>
	  		<Content></Content>
	  	</__JS_ENCRYPT_KEY__>
	  	<JavaScriptEnabled>
	  		<Type>HiddenDisplay</Type>
	  		<Content>N</Content>
	</JavaScriptEnabled>
	
     <helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocationSearchResult</Content>
	</helpPage>       
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>

</LocationSearchResult>
