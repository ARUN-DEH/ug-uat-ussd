<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_ConfirmSend>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style>PageTypeAlert</Style>
    </NavigationHeader> 
    <mba:mbparam/>
        <Alert>
                <Type>Dialog</Type> 
                <Title></Title>
                <Style></Style>  
                <Message>
                    <Type>Display</Type>
                    <Content>Mail does not have subject. Do you want to send?
                    </Content>
                    <Style>dialogText</Style>
                </Message>
                
                <ButtonTag>
                    <Type>Button</Type> 
                    <DisplayType>DialogButton</DisplayType> 
                    <Value>No</Value>
                    <Target Action="Dismiss"></Target>
                </ButtonTag>
                
                <Button_Yes>
                    <Type>Button</Type> 
                    <DisplayType>DialogButton</DisplayType> 
                    <Value>Yes</Value>
                    <Target Action="Submit"></Target>
                </Button_Yes>
            </Alert>
            <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	

	</Mails_ConfirmSend>