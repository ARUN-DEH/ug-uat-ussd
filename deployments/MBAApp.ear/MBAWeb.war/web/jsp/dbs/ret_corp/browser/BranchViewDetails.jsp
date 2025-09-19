<%@ include file="CommonInclude.jsp" %>

<BranchViewDetails>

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
					<message>
		<Type>Display</Type>
		<Content>Branch View Details</Content>
		<Style>headerText</Style>
</message>
			</List>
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
                          <mba:when test="${empty(ValueObject8)}">
                        <Step1>
                                                            <Type>Display</Type>
                                                            <Content>No Branch found</Content>
                                                            <Style>BodyText</Style>
                        </Step1> 
                          </mba:when>  
                          <mba:otherwise>
                          
                        
                          <Combo1>
                        <Type>Combo</Type>
                        <Style>Bodytext</Style>
                        <ComboList>
                                    <List>
                                    			<Step1>
                                                            <Type>Display</Type>
                                                            <Content>Branch Name : </Content>
                                                            <Style>Bodytext</Style>
                                                </Step1>
                                    			
                                                <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out value="${ValueObject8.MBranchName}"/></Content>
                                                            <Style>Bodytext</Style>
                                                </Step1>
                                    </List>
                                    
                                   
                                     </ComboList>
                      
            </Combo1>
            <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
            <Combo1>
                        <Type>Combo</Type>
                        <Style>Bodytext</Style>
                        <ComboList>
                                    <List>
                                    			<Step1>
                                                            <Type>Display</Type>
                                                            <Content> Branch Code : </Content>
                                                            <Style>Bodytext</Style>
                                                </Step1>
                                    			
                                                <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out value="${ValueObject8.MBranchCode}"/></Content>
                                                            <Style>Bodytext</Style>
                                                </Step1>
                                    </List>                                    
                                    
                                     </ComboList>
                      
            </Combo1>
            
              <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
            
            <Combo1>
                        <Type>Combo</Type>
                        <Style>Bodytext</Style>
                        <ComboList>
                                    <List>
                                    			<Step1>
                                                            <Type>Display</Type>
                                                            <Content>Postal Address : </Content>
                                                            <Style>Bodytext</Style>
                                                </Step1>
                                    			
                                                <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out value="${ValueObject8.MPostalAddress}"/></Content>
                                                            <Style>Bodytext</Style>
                                                </Step1>
                                    </List>                                    
                                  
                                     </ComboList>
                      
            </Combo1>            
            
              <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
			
            <Combo1>
                        <Type>Combo</Type>
                        <Style>Bodytext</Style>
                        <ComboList>
                                    <List>
                                                      <Step1>
                                                            <Type>Display</Type>
                                                            <Content>Operating  Time </Content>
                                                            <Style>BodyText</Style>
                                                </Step1>                                                      
                                               
                                    </List>
                                    <List>
                                                <Space1>
                                                            <Type>Space</Type>
                                                            <Value>&amp;#32;</Value>
                                                </Space1>
                                    </List>
                                     </ComboList>
                      
            </Combo1>   
<OperatingTime border="1">
                  <Type>Table</Type>
                  <Style>AccountsDisplayTableStyle</Style>
                  <OperatingTimeHeader>
                        <Type>THeader</Type>
                        <Column1>
                              <acc1>
                                    <Type>Display</Type>
                                    <Content>Days  </Content>
                                    <Style>BodyText</Style>
                              </acc1>
                        </Column1>
                        <Column2>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>Lobby Hours</Content>
                                    <Style>BodyText</Style>
                              </acc2>
                        </Column2>
                  </OperatingTimeHeader>
            
                        <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Monday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MMonOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Tuesday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MTueOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Wednesday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MWedOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Thursday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MThuOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Friday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MFriOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Saturday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MSatOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Sunday :</Content>
                                          <Style>BodyText</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MSunOT}"/></Content>
                                          <Style>BodyText</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
            
            </OperatingTime>
            
           
              <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
             <Combo1>
                        <Type>Combo</Type>
                        <Style>Bodytext</Style>
                        <ComboList>
                                   <List>
                                    			<Step1>
                                                            <Type>Display</Type>
                                                            <Content>Service Offered : </Content>
                                                            <Style>BodyText</Style>
                                                </Step1>
                                    			
                                                <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out value="${ValueObject8.MServicesOffered}"/></Content>
                                                            <Style>BodyText</Style>
                                                </Step1>
                                    </List>
                                    
                                     </ComboList>
                      
            </Combo1>
            
              <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
             <Combo1>
                        <Type>Combo</Type>
                        <Style>Bodytext</Style>
                        <ComboList>
                                   <List>	
                                    			
                                                <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out value="${ValueObject8.MAtmDisclaimerText}"/></Content>
                                                            <Style>BodyText</Style>
                                                </Step1>
                                    </List>
                                    
                                     </ComboList>
                      
            </Combo1>
              <LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
            
            
            
	</mba:otherwise>
                                               
</mba:choose>

 <mba:if test="${BRANCH_LOCATION eq 'BRANCH_LOCATION'}">
 <Combo1>
      <Type>Combo</Type>
      <Style>Bodytext</Style>
      <ComboList>
	 <List>
	 
	  <ViewBranchMap>
		<Type>Button</Type>
		<DisplayType>ViewMap</DisplayType>
		<Value>ViewMap</Value>
		<Style>selectButton</Style>
	</ViewBranchMap>
            
   </List>
   </ComboList>
   </Combo1>
   </mba:if> 
   	
   	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>BranchViewDetails</Content>
	</helpPage>
	
	<index>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="index" object="cache"/></Content>
	 </index>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>

</BranchViewDetails>