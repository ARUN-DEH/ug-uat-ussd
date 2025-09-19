<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<iPhone_RegBillerDetails>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>
     
     <mba:mbparam/>
    
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Biller Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
    <mba:Help/>
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
   
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="330"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="360" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                         
				<mba:set value="${ValueObject8}" var="billers" ></mba:set>

                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Biller Name :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerName}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="45" Width="320" Height="2" />
    			</seperator>  
    			
    			
    			<SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Biller Type :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerDesc}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="30" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
				
				<seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="45" Width="320" Height="2" />
    			</seperator> 
				
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerNickName}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="60" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>				
				
				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Subscription Date :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.subscriptionDate}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="92" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
               <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="105" Width="320" Height="2" />
    			</seperator>   
				
				
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
	<c:if test="${fn:length(fn:trim(payeeFormat))>0}" > 
		<c:forEach items="${fields}" var="field" varStatus="i">
		
		
					<SuccessPage_PayeeFormatDisplay>
						<Type>Display</Type>
						<Content>${fn:trim(fn:split(field,'|')[0])} :</Content>
						<Style>10.2.1_TransactionList_HeaderLabel</Style>
						<Frame X="15" Y="120" Width="200" Height="60"/>
					</SuccessPage_PayeeFormatDisplay>						
										<SuccessPage_PayeeFormatValueDisplay>
											<Type>Display</Type>
											<Content><mba:out value="${billers.consumerCode}"/></Content>
											<Style>10.2.1_TransactionList_HeaderLabel</Style>
											<Frame X="140" Y="120" Width="200" Height="60"/>
				</SuccessPage_PayeeFormatValueDisplay>
				
				
				   <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="135" Width="320" Height="2" />
    			</seperator>
					
		</c:forEach>
		</c:if>
		
 			
				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="150" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.autoPayRequired}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="150" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
               <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="165" Width="320" Height="2" />
    			</seperator>
                
                <mba:set var="status" value="Yes"></mba:set>
				<mba:choose>
				<mba:when test="${billers.autoPayRequired eq status}">
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="165" Width="320" Height="2" />
    			</seperator>
    			
    			
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Mode :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.autoPayMode}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="195" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Limit Amount :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="215" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.limitAmount}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="215" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="225" Width="320" Height="2" />
    			</seperator>
               
               <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Debit Acount :</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="245" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.debitAccount}" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="140" Y="245" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
             	</mba:when>
             	</mba:choose>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="255" Width="320" Height="2" />
    			</seperator>
                        
            <ContinueDeleteRq>
                 <Type>Button</Type>
                 <DisplayType>Image</DisplayType>
       			 <Value>Delete</Value>
       			 <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
       			 <Target Action="Submit"></Target>
       			 <Frame X="160" Y="300" Width="60" Height="30"/>
    		</ContinueDeleteRq>
    		
    		<ModifyBiller>
        			<Type>Button</Type>
      			 	 <DisplayType>Image</DisplayType>
             	   <Value>Modify</Value>
       			 	<Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
       				 <ImgSrc>logout_plain.png</ImgSrc>
       			 <Target Action="Submit"></Target>       			
       			 <Frame X="80" Y="300" Width="60" Height="30"/>
    		</ModifyBiller> 
            
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>

</iPhone_RegBillerDetails>
